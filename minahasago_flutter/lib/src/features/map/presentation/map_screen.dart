import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:minahasago_flutter/src/features/group/screens/group_lobby_screen.dart';
import 'package:minahasago_flutter/screens/app_gate.dart';
import 'package:minahasago_client/minahasago_client.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/osrm_service.dart';

// ===== SPRINT 5: GROUP IMPORTS =====
import '../../group/state/group_realtime_controller.dart';
import '../../../core/app_client.dart';

const bool kEnableGroupRealtime = true; // Sprint 6: realtime lokasi anggota

class MapScreen extends StatefulWidget {
  /// Legacy params (dari fase sebelumnya). Saat ini TIDAK dipakai lagi,
  /// karena realtime group diambil dari group aktif user (server-side).
  final bool groupMode;
  final int? groupId;

  const MapScreen({
    super.key,
    this.groupMode = false,
    this.groupId,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final OsrmService _osrm = OsrmService();
  final GroupRealtimeController _groupRtc = GroupRealtimeController();
  final Map<String, List<LatLng>> _osrmSegCache = {};

  // ===== DESTINATION STATE =====
  List<Destination> _destinations = [];
  List<Marker> _destinationMarkers = [];

  Timer? _uiThrottleTimer;
  bool _uiDirty = false;

  List<Marker> _groupMarkers = [];

  // Polyline routing OSRM
  List<LatLng> _routePoints = [];
  bool _routing = false;

  // Default center Minahasa (Tondano)
  static const LatLng _defaultCenter = LatLng(1.3056, 124.9120);
  static const double _defaultZoom = 12.0;

  // Destinasi dari DB (120 titik dari Excel)
  Destination? _selectedDestination;

  bool _loadingDestinations = false;
  String? _destinationsError;

  // ===== GPS STATE =====
  StreamSubscription<Position>? _posSub;
  Position? _currentPos;

  Timer? _rerouteDebounce;
  final bool _useBellmanFordMode = false; // kalau kamu punya Mode 1 vs Mode 2

  // Dipakai untuk banner info (biar tidak “unused”)
  String? _locationError;

  // ===== SPRINT 5: GROUP STATE =====
  Timer? _sendLocationTimer;
  String? _groupError;

  bool _loggingOut = false;

  DateTime _lastPosUiUpdate = DateTime.fromMillisecondsSinceEpoch(0);
  bool _sendingMyLocation = false;

  DateTime _lastGroupMarkerBuild = DateTime.fromMillisecondsSinceEpoch(0);

  // ===== AUTO REROUTE STATE =====
  LatLng? _lastRerouteFrom;
  DateTime _lastRerouteAt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _autoRerouteEnabled = true;

  // tuning produksi
  static const double _rerouteMinMoveMeters = 25; // user geser >= 25m → reroute
  static const Duration _rerouteMinInterval =
      Duration(seconds: 4); // minimal jeda reroute
  static const Duration _rerouteDebounceDelay = Duration(milliseconds: 650);

  @override
  void initState() {
    super.initState();

    _loadDestinations(); // ✅ WAJIB supaya 120 titik muncul & cache dibangun

    _initLocationTracking();
    _groupRtc.addListener(_onGroupRtcChanged);
    _initGroupRealtimeFromActiveGroup();
  }

  @override
  void dispose() {
    _rerouteDebounce?.cancel();
    _rerouteDebounce = null;

    _posSub?.cancel();
    _posSub = null;

    _sendLocationTimer?.cancel();
    _sendLocationTimer = null;

    _uiThrottleTimer?.cancel();
    _uiThrottleTimer = null;

    _groupRtc.removeListener(_onGroupRtcChanged);
    _groupRtc.dispose();

    super.dispose();
  }

  void _onGroupRtcChanged() {
    if (!mounted) return;

    _uiDirty = true;

    _uiThrottleTimer ??= Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      if (!_uiDirty) return;

      _uiDirty = false;

      final now = DateTime.now();
      if (now.difference(_lastGroupMarkerBuild).inMilliseconds < 500) return;
      _lastGroupMarkerBuild = now;

      final utcNow = DateTime.now().toUtc();
      const memberTtl = Duration(seconds: 60);

      final markers = _groupRtc.members.values
          .where((m) => utcNow.difference(m.updatedAt.toUtc()) <= memberTtl)
          .map((m) => Marker(
                point: LatLng(m.lat, m.lon),
                width: 44,
                height: 44,
                child: _RotatingMemberMarker(
                  headingDeg: m.heading,
                ),
              ))
          .toList();

      setState(() {
        _groupMarkers = markers;
      });
    });
  }

  // ignore: unused_element
  Future<void> _stopGroupRealtime() async {
    _sendLocationTimer?.cancel();
    _sendLocationTimer = null;
    await _groupRtc.stop();
  }

  void _startSendLocationTimer() {
    _sendLocationTimer?.cancel();

    _sendLocationTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      final pos = _currentPos;
      if (pos == null) return;

      if (!_groupRtc.isRunning) return;

      if (_sendingMyLocation) return;
      _sendingMyLocation = true;

      try {
        await _groupRtc
            .updateMyLocation(
              lat: pos.latitude,
              lng: pos.longitude,
              heading: pos.heading.isFinite ? pos.heading : null,
              speed: pos.speed.isFinite ? pos.speed : null,
            )
            // ✅ timeout lebih kecil biar tidak menggantung lama
            .timeout(const Duration(seconds: 4));

        if (!mounted) return;
        if (_groupError != null) setState(() => _groupError = null);
      } on TimeoutException {
        // ✅ jangan bikin groupError terus menerus, cukup info ringan sesekali
        _toastOnce('Realtime timeout (koneksi lambat). Coba lagi...');
      } catch (e) {
        if (!mounted) return;
        setState(() => _groupError = 'Gagal kirim lokasi realtime: $e');
      } finally {
        _sendingMyLocation = false;
      }
    });
  }

  DateTime? _lastToastAt;
  void _toastOnce(String msg) {
    final now = DateTime.now();

    if (_lastToastAt != null &&
        now.difference(_lastToastAt!) < const Duration(seconds: 5)) {
      return;
    }

    _lastToastAt = now;

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Future<void> _initGroupRealtimeFromActiveGroup() async {
    try {
      final g = await AppClient.client.group.getMyActiveGroup();
      if (!mounted) return;

      if (g == null) {
        // ✅ user tidak punya group aktif → stop realtime & bersihkan state
        await _groupRtc.stop();
        _sendLocationTimer?.cancel();
        if (mounted) setState(() => _groupError = null);
        return;
      }

      // Start subscribe realtime untuk group aktif.
      await _groupRtc.start(g.groupId);

      // Start timer kirim lokasi berkala.
      _startSendLocationTimer();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _groupError = 'Gagal start group realtime: $e';
      });
    }
  }

  Future<void> _initLocationTracking() async {
    try {
      final ok = await _ensureLocationPermission();
      if (!ok) return;

      final first = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      ).timeout(const Duration(seconds: 8));

      if (!mounted) return;
      setState(() {
        _currentPos = first;
        _locationError = null;
      });

      const settings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0, // ✅ penting: biar update emulator langsung kebaca
      );

      _posSub = Geolocator.getPositionStream(locationSettings: settings).listen(
        (pos) {
          if (!mounted) return;

          final now = DateTime.now();
          if (now.difference(_lastPosUiUpdate).inMilliseconds < 800) return;
          _lastPosUiUpdate = now;

          setState(() {
            _currentPos = pos;
            _locationError = null;
          });

          _maybeAutoReroute();

          // ✅ AUTO REROUTE (debounce)
          if (_autoRerouteEnabled &&
              _selectedDestination != null &&
              !_routing) {
            _rerouteDebounce?.cancel();
            _rerouteDebounce = Timer(const Duration(milliseconds: 700), () {
              if (!mounted) return;

              // Mode 2 (Bellman-Ford + OSRM per segmen)
              if (_useBellmanFordMode) {
                _routeMode2BellmanFord(); // pastikan fungsi ini ada
              } else {
                _routeToSelected(); // Mode 1 OSRM langsung
              }
            });
          }
        },
        onError: (_) {
          if (!mounted) return;
          setState(() {
            _locationError = 'Gagal membaca lokasi. Pastikan GPS aktif.';

            _scheduleAutoReroute();
          });
        },
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _locationError = 'Lokasi tidak tersedia. Coba aktifkan GPS/Location.';
      });
    }
  }

  Future<bool> _ensureLocationPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _locationError = 'GPS/Location masih OFF. Aktifkan dulu di device.';
      });
      return false;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      setState(() {
        _locationError =
            'Izin lokasi ditolak. Aktifkan izin lokasi untuk memakai fitur ini.';
      });
      return false;
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _locationError =
            'Izin lokasi ditolak permanen. Buka Settings > Apps > MinahasaGo > Permissions > Location.';
      });
      return false;
    }

    setState(() => _locationError = null);
    return true;
  }

  void _selectDestination(Destination d) {
    setState(() => _selectedDestination = d);

    if (_autoRerouteEnabled) {
      _rerouteDebounce?.cancel();
      _rerouteDebounce = Timer(const Duration(milliseconds: 250), () {
        if (!mounted) return;
        _autoRouteToSelected();
      });
    }
  }

  void _clearSelection() {
    setState(() => _selectedDestination = null);
  }

  Future<void> _autoRouteToSelected() async {
    final pos = _currentPos;
    final dest = _selectedDestination;

    if (pos == null || dest == null) return;

    // throttle reroute (anti spam)
    final now = DateTime.now();
    if (now.difference(_lastRerouteAt) < _rerouteMinInterval) return;

    final from = LatLng(pos.latitude, pos.longitude);
    final to = LatLng(dest.latitude, dest.longitude);

    // cek jarak perpindahan (anti reroute kecil)
    if (_lastRerouteFrom != null) {
      final moved = const Distance().as(
        LengthUnit.Meter,
        _lastRerouteFrom!,
        from,
      );
      if (moved < _rerouteMinMoveMeters) return;
    }

    _lastRerouteAt = now;
    _lastRerouteFrom = from;

    await _routeWithCache(from: from, to: to);
  }

  Future<void> _centerToMyLocation() async {
    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      ).timeout(const Duration(seconds: 8));

      if (!mounted) return;

      setState(() {
        _currentPos = pos; // ✅ update marker juga
        _locationError = null;
      });

      _mapController.move(LatLng(pos.latitude, pos.longitude), 16.0);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lokasi belum tersedia. Pastikan GPS aktif.'),
        ),
      );
    }
  }

  Future<void> _routeMode2BellmanFord() async {
    final pos = _currentPos;
    final dest = _selectedDestination;

    if (pos == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lokasi user belum tersedia.')),
      );
      return;
    }
    if (dest?.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Pilih destinasi dulu (tap marker merah).')),
      );
      return;
    }

    final userLatLng = LatLng(pos.latitude, pos.longitude);
    final startId = _findNearestDestinationId(userLatLng);
    final endId = dest!.id!;

    if (startId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('Destinasi belum termuat untuk menentukan start node.')),
      );
      return;
    }

    setState(() {
      _routing = true;
      _routePoints = [];
    });

    try {
      // 1) Bellman-Ford
      final rr = await AppClient.client.routing.getRoute(startId, endId);

      if (!mounted) return;

      if (!rr.reachable || rr.pathIds.isEmpty) {
        setState(() {
          _routing = false;
          _routePoints = [];
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Bellman-Ford: ${rr.message}')),
        );
        return;
      }

      // 2) pathIds -> koordinat
      final nodes =
          await AppClient.client.routing.getDestinationsByIds(ids: rr.pathIds);
      final byId = {for (final d in nodes) d.id!: d};

      final nodePoints = <LatLng>[];
      for (final id in rr.pathIds) {
        final d = byId[id];
        if (d == null) continue;
        nodePoints.add(LatLng(d.latitude, d.longitude));
      }

      if (nodePoints.isEmpty) {
        setState(() {
          _routing = false;
          _routePoints = [];
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Node path kosong (mapping id->koordinat gagal).')),
        );
        return;
      }

      // 3) OSRM per segmen + merge polyline
      final merged = <LatLng>[];

      Future<void> addSegment(LatLng a, LatLng b, {required String key}) async {
        final seg = _osrmSegCache[key] ?? await _osrm.route(from: a, to: b);
        _osrmSegCache[key] = seg;

        if (seg.isEmpty) return;

        if (merged.isNotEmpty) {
          merged.addAll(seg.skip(1));
        } else {
          merged.addAll(seg);
        }
      }

      // segmen0: GPS -> node start
      await addSegment(userLatLng, nodePoints.first, key: 'gps->$startId');

      // segmen node->node
      for (int i = 0; i < nodePoints.length - 1; i++) {
        final aId = rr.pathIds[i];
        final bId = rr.pathIds[i + 1];
        await addSegment(nodePoints[i], nodePoints[i + 1], key: '$aId->$bId');
      }

      if (!mounted) return;

      setState(() {
        _routePoints = merged;
        _routing = false;
      });

      if (merged.isNotEmpty) {
        final mid = merged[merged.length ~/ 2];
        _mapController.move(mid, 14.0);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _routing = false;
        _routePoints = [];
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Mode 2 gagal: $e')),
      );
    }
  }

  Future<void> _maybeAutoReroute() async {
    if (!_autoRerouteEnabled) return;

    final pos = _currentPos;
    final dest = _selectedDestination;
    if (pos == null || dest == null) return;

    // kalau belum pernah route, jangan auto-route
    if (_routePoints.isEmpty) return;

    final now = DateTime.now();
    if (now.difference(_lastRerouteAt) < _rerouteMinInterval) return;

    final from = LatLng(pos.latitude, pos.longitude);

    // cek jarak perpindahan dari reroute terakhir
    if (_lastRerouteFrom != null) {
      final moved = Geolocator.distanceBetween(
        _lastRerouteFrom!.latitude,
        _lastRerouteFrom!.longitude,
        from.latitude,
        from.longitude,
      );

      if (moved < _rerouteMinMoveMeters) return;
    }

    // ✅ update marker baseline reroute
    _lastRerouteFrom = from;
    _lastRerouteAt = now;

    // ✅ reroute tanpa bikin UX terasa “kedip”
    try {
      final points = await _osrm.route(
        from: from,
        to: LatLng(dest.latitude, dest.longitude),
      );

      if (!mounted) return;
      if (points.isEmpty) return;

      setState(() {
        _routePoints = points;
        _lastRerouteFrom = LatLng(pos.latitude, pos.longitude);
        _lastRerouteAt = DateTime.now();
      });
    } catch (_) {
      // biarkan silent (jangan spam snackbar)
    }
  }

  Future<void> _logout() async {
    if (_loggingOut) return;
    setState(() => _loggingOut = true);
    try {
      //hentikan timer kirim lokasi
      _sendLocationTimer?.cancel();
      _sendLocationTimer = null;

      //hentikan realtime group
      await _groupRtc.stop();

      //Logout menggunakan Firebase Auth
      await FirebaseAuth.instance.signOut();

      if (!mounted) return;

      //kembali ke AppGate dan hapus seluruh navigati story
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const AppGate(),
        ),
        (_) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      setState(() => _loggingOut = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Logout Firebase gagal:${e.message ?? e.code}')));
    } catch (e) {
      if (!mounted) return;
      setState(() => _loggingOut = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Logout gagal:$e')));
    }
  }

  Future<void> _loadDestinations() async {
    if (_loadingDestinations) return;

    setState(() {
      _loadingDestinations = true;
      _destinationsError = null;
    });

    try {
      final list = await AppClient.client.destination.getAllDestinations(
        limit: 500,
        offset: 0,
      );

      if (!mounted) return;

      setState(() {
        _destinations = list;
        _rebuildDestinationMarkers(); // ✅ cache dibangun sekali
      });

      debugPrint('Destinations loaded: ${list.length}');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _destinationsError = 'Gagal memuat destinasi: $e';
      });
    } finally {
      if (mounted) {
        setState(() => _loadingDestinations = false);
      }
    }
  }

  void _rebuildDestinationMarkers() {
    _destinationMarkers = _destinations.map((d) {
      return Marker(
        point: LatLng(d.latitude, d.longitude),
        width: 44,
        height: 44,
        child: GestureDetector(
          onTap: () async {
            _selectDestination(d);
            if (_autoRerouteEnabled) {
              await _autoRouteToSelected();
            }
          },
          child: const Icon(Icons.location_on, color: Colors.red, size: 40),
        ),
      );
    }).toList();
  }

  double _distanceMeters(LatLng a, LatLng b) {
    const r = 6371000.0; // meter
    final dLat = (b.latitude - a.latitude) * 0.017453292519943295;
    final dLon = (b.longitude - a.longitude) * 0.017453292519943295;
    final lat1 = a.latitude * 0.017453292519943295;
    final lat2 = b.latitude * 0.017453292519943295;

    final h = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(lat1) * cos(lat2) * (sin(dLon / 2) * sin(dLon / 2));
    final c = 2 * atan2(sqrt(h), sqrt(1 - h));
    return r * c;
  }

  int? _findNearestDestinationId(LatLng user) {
    if (_destinations.isEmpty) return null;

    double bestDist = double.infinity;
    int? bestId;

    for (final d in _destinations) {
      final id = d.id;
      if (id == null) continue;

      final dist = Geolocator.distanceBetween(
        user.latitude,
        user.longitude,
        d.latitude,
        d.longitude,
      );

      if (dist < bestDist) {
        bestDist = dist;
        bestId = id;
      }
    }

    return bestId;
  }

  Future<void> _routeToSelected({bool isAuto = false}) async {
    final pos = _currentPos;
    final dest = _selectedDestination;

    if (pos == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lokasi user belum tersedia.')),
      );
      return;
    }
    if (dest == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Pilih destinasi dulu (tap marker merah).')),
      );
      return;
    }

    // ✅ Manual route: boleh reset polyline biar terasa "fresh"
    // ✅ Auto route: JANGAN reset polyline biar tidak "kedip"
    setState(() {
      _routing = true;
      if (!isAuto) _routePoints = [];
    });

    try {
      final points = await _osrm.route(
        from: LatLng(pos.latitude, pos.longitude),
        to: LatLng(
            dest.latitude, dest.longitude), // ✅ FIX: bukan dest.lat/dest.lon
      );

      if (!mounted) return;

      if (points.isEmpty) {
        setState(() {
          _routing = false;
          if (!isAuto) _routePoints = [];
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Rute tidak ditemukan untuk titik ini.')),
        );
        return;
      }

      setState(() {
        _routePoints = points;
        _routing = false;
      });

      // Auto: jangan paksa move kamera setiap update
      // Manual: boleh center ke rute
      if (!isAuto) {
        final mid = points[points.length ~/ 2];
        _mapController.move(mid, 14.0);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _routing = false;
        if (!isAuto) _routePoints = [];
      });

      // Auto: jangan spam snackbar saat koneksi putus
      if (!isAuto) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text('Routing engine belum berjalan / tidak bisa diakses.'),
          ),
        );
      }
    }
  }

  Future<List<LatLng>> _routeWithCache({
    required LatLng from,
    required LatLng to,
  }) async {
    String keyFor(LatLng a, LatLng b) {
      String f(double x) => x.toStringAsFixed(5);
      return '${f(a.latitude)},${f(a.longitude)}->${f(b.latitude)},${f(b.longitude)}';
    }

    final key = keyFor(from, to);

    final cached = _osrmSegCache[key];
    if (cached != null && cached.isNotEmpty) return cached;

    final points = await _osrm.route(from: from, to: to);
    _osrmSegCache[key] = points;
    return points;
  }

  void _scheduleAutoReroute() {
    if (!_autoRerouteEnabled) return;
    if (_routing) return;

    final pos = _currentPos;
    final dest = _selectedDestination;
    if (pos == null || dest == null) return;

    final from = LatLng(pos.latitude, pos.longitude);
    final now = DateTime.now();

    // 1) throttle by time
    if (now.difference(_lastRerouteAt) < _rerouteMinInterval) return;

    // 2) throttle by movement
    final last = _lastRerouteFrom;
    if (last != null) {
      final moved = _distanceMeters(last, from);
      if (moved < _rerouteMinMoveMeters) return;
    }

    // 3) debounce (anti spam OSRM)
    _rerouteDebounce?.cancel();
    _rerouteDebounce = Timer(_rerouteDebounceDelay, () async {
      if (!mounted) return;
      if (!_autoRerouteEnabled) return;

      final pos2 = _currentPos;
      final dest2 = _selectedDestination;
      if (pos2 == null || dest2 == null) return;

      final from2 = LatLng(pos2.latitude, pos2.longitude);

      _lastRerouteFrom = from2;
      _lastRerouteAt = DateTime.now();

      await _routeToSelected(
          isAuto: true); // ✅ pakai fungsi route yang sudah ada
    });
  }

  @override
  Widget build(BuildContext context) {
    final userMarkers = <Marker>[];
    final pos = _currentPos;
    if (pos != null) {
      userMarkers.add(
        Marker(
          point: LatLng(pos.latitude, pos.longitude),
          width: 48,
          height: 48,
          child: const Icon(Icons.my_location, size: 32, color: Colors.blue),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('MinahasaGo Map'),
        actions: [
          Row(
            children: [
              const Text(
                'Auto Route',
                style: TextStyle(fontSize: 12),
              ),
              Switch(
                value: _autoRerouteEnabled,
                onChanged: (v) {
                  setState(() {
                    _autoRerouteEnabled = v;
                  });
                },
              ),
            ],
          ),
          TextButton.icon(
            onPressed: _loggingOut ? null : _logout,
            icon: _loggingOut
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _defaultCenter,
              initialZoom: _defaultZoom,
              onTap: (tapPos, latLng) => _clearSelection(),
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all, // ✅ pan + zoom + pinch + rotate
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.minahasago_flutter',
              ),

              // Polyline OSRM
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _routePoints,
                    strokeWidth: 4,
                  ),
                ],
              ),

              MarkerClusterLayerWidget(
                options: MarkerClusterLayerOptions(
                  markers: _destinationMarkers,
                  maxClusterRadius: 45,
                  size: const Size(44, 44),
                  rotate: false,
                  builder: (context, markers) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: Colors.red,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        markers.length.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Markers (dest + user + group)
              MarkerLayer(
                markers: [
                  ...userMarkers,
                  ..._groupMarkers, // ✅ ini harus ada
                ],
              ),
            ],
          ),

          // Popup destinasi
          if (_selectedDestination != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: _DestinationPopup(
                title: _selectedDestination!.name,
                onClose: _clearSelection,
              ),
            ),

          // Banner error lokasi (ramah)
          if (_locationError != null)
            Positioned(
              left: 16,
              right: 16,
              top: 16,
              child: _InfoBanner(text: _locationError!),
            ),

          // ===== SPRINT 5: Banner error group =====
          if (_groupError != null)
            Positioned(
              left: 16,
              right: 16,
              top: _locationError != null ? 72 : 16,
              child: _InfoBanner(text: _groupError!),
            ),

          if (_loadingDestinations)
            const Positioned(
              left: 16,
              right: 16,
              top: 110,
              child: _InfoBanner(text: 'Memuat destinasi dari server...'),
            ),

          if (_destinationsError != null)
            Positioned(
              left: 16,
              right: 16,
              top: 110,
              child: _InfoBanner(text: _destinationsError!),
            ),

          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.all(8),
              color: Colors.black54,
              child: Text(
                'members=${_groupRtc.members.length}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),

      // TIGA tombol: Group + My Location + Route (FAB lama tetap)
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ===== SPRINT 5: tombol Group =====
          FloatingActionButton.extended(
            heroTag: 'group',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GroupLobbyScreen()),
              );
              if (!mounted) return;
              if (kEnableGroupRealtime) {
                _sendLocationTimer?.cancel(); // ✅ stop timer lama dulu
                await _initGroupRealtimeFromActiveGroup();
              }
            },
            icon: const Icon(Icons.group),
            label: const Text('Group'),
          ),
          const SizedBox(height: 12),

          FloatingActionButton.extended(
            heroTag: 'my-location',
            onPressed: _centerToMyLocation,
            icon: const Text('📍', style: TextStyle(fontSize: 18)),
            label: const Text('My Location'),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.extended(
            heroTag: 'route',
            onPressed: _routing ? null : _routeToSelected,
            icon: _routing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.alt_route),
            label: Text(_routing ? 'Routing...' : 'Route'),
          ),
        ],
      ),
    );
  }
}

class _DestinationPopup extends StatelessWidget {
  final String title;
  final VoidCallback onClose;

  const _DestinationPopup({
    required this.title,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          children: [
            const Icon(Icons.place),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              onPressed: onClose,
              icon: const Icon(Icons.close),
              tooltip: 'Tutup',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  final String text;
  const _InfoBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: Colors.orange),
            const SizedBox(width: 8),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }
}

class _RotatingMemberMarker extends StatelessWidget {
  final double? headingDeg;
  const _RotatingMemberMarker({this.headingDeg});

  @override
  Widget build(BuildContext context) {
    final h = (headingDeg ?? 0.0);
    final angle = h * 3.141592653589793 / 180.0;

    return Transform.rotate(
      angle: angle,
      child: const Icon(
        Icons.navigation,
        color: Colors.blue,
        size: 34,
      ),
    );
  }
}
