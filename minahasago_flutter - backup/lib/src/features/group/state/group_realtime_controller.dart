import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:minahasago_client/minahasago_client.dart';
import '../../../core/app_client.dart';

class GroupRealtimeController extends ChangeNotifier {
  // ✅ DEV FRIENDLY: TTL lebih panjang biar marker tidak hilang saat koneksi emulator lambat.
  static const Duration memberTtl = Duration(seconds: 60);
  static const Duration pruneEvery = Duration(seconds: 5);

  StreamSubscription<GroupLocationUpdate>? _sub;
  Timer? _pruneTimer;

  int? _groupId;

  final Map<String, GroupLocationUpdate> _members = {};
  final Map<String, DateTime> _lastSeen = {};

  Object? _lastError;

  // ✅ reconnect state
  Timer? _retryTimer;
  int _retryCount = 0;

  int? get groupId => _groupId;
  Map<String, GroupLocationUpdate> get members => Map.unmodifiable(_members);
  Object? get lastError => _lastError;
  bool get isRunning => _sub != null;

  Future<void> start(int groupId) async {
    // kalau group sama dan sudah running, tidak usah restart
    if (_groupId == groupId && _sub != null) return;

    await stop();

    _groupId = groupId;
    _lastError = null;
    _retryCount = 0;

    // ✅ jangan clear members saat start? (boleh clear supaya bersih)
    _members.clear();
    _lastSeen.clear();
    notifyListeners();

    _startPruneTimer();

    _startStream();
  }

  void _startStream() {
    final gid = _groupId;
    if (gid == null) return;

    try {
      final stream = AppClient.client.group.subscribeLocations(groupId: gid);

      _sub = stream.listen(
        (evt) {
          final uid = evt.userIdentifier;

          _members[uid] = evt;

          // ✅ simpan lastSeen dengan waktu sekarang UTC
          // (Kalau model kamu punya evt.updatedAt, lebih bagus pakai itu)
          _lastSeen[uid] = DateTime.now().toUtc();

          // ✅ reset error & retry count saat dapat data
          if (_lastError != null || _retryCount != 0) {
            _lastError = null;
            _retryCount = 0;
          }

          notifyListeners();
        },
        onError: (e, st) {
          _lastError = e;
          notifyListeners();
          _scheduleReconnect();
        },
        onDone: () {
          // ✅ stream closed → coba reconnect
          _scheduleReconnect();
        },
        cancelOnError: false,
      );
    } catch (e) {
      _lastError = e;
      notifyListeners();
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    final gid = _groupId;
    if (gid == null) return;

    // kalau sudah ada retry yang berjalan, jangan dobel
    if (_retryTimer != null) return;

    // exponential-ish backoff (maks 10 detik)
    _retryCount++;
    final waitSeconds = (_retryCount * 2).clamp(2, 10);

    _retryTimer = Timer(Duration(seconds: waitSeconds), () async {
      _retryTimer = null;

      // cancel sub lama kalau masih ada
      await _sub?.cancel();
      _sub = null;

      // coba start stream lagi
      _startStream();
    });
  }

  Future<void> stop() async {
    _retryTimer?.cancel();
    _retryTimer = null;
    _retryCount = 0;

    await _sub?.cancel();
    _sub = null;

    _pruneTimer?.cancel();
    _pruneTimer = null;

    _groupId = null;
    _members.clear();
    _lastSeen.clear();
    _lastError = null;

    notifyListeners();
  }

  Future<void> updateMyLocation({
    required double lat,
    required double lng,
    double? heading,
    double? speed,
  }) async {
    final gid = _groupId;
    if (gid == null) {
      throw StateError('GroupRealtimeController belum start(groupId).');
    }

    // ✅ kasih timeout agar tidak menggantung lama di emulator lambat
    await AppClient.client.group
        .updateMyLocation(
          groupId: gid,
          lat: lat,
          lng: lng,
          heading: heading,
          speed: speed,
        )
        .timeout(const Duration(seconds: 4));
  }

  void _startPruneTimer() {
    _pruneTimer?.cancel();
    _pruneTimer = Timer.periodic(pruneEvery, (_) => _pruneStaleMembers());
  }

  void _pruneStaleMembers() {
    if (_members.isEmpty) return;

    final now = DateTime.now().toUtc();
    final toRemove = <String>[];

    _lastSeen.forEach((uid, last) {
      if (now.difference(last) > memberTtl) {
        toRemove.add(uid);
      }
    });

    if (toRemove.isEmpty) return;

    for (final uid in toRemove) {
      _members.remove(uid);
      _lastSeen.remove(uid);
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    _retryTimer = null;

    _sub?.cancel();
    _sub = null;

    _pruneTimer?.cancel();
    _pruneTimer = null;

    super.dispose();
  }
}
