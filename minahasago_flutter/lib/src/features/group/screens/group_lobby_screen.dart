import 'package:flutter/material.dart';

import '../services/group_service.dart';

class GroupLobbyScreen extends StatefulWidget {
  const GroupLobbyScreen({super.key});

  @override
  State<GroupLobbyScreen> createState() => _GroupLobbyScreenState();
}

class _GroupLobbyScreenState extends State<GroupLobbyScreen> {
  final _svc = GroupService();

  final _groupNameCtrl = TextEditingController(text: 'MinahasaGo Group');
  final _joinCodeCtrl = TextEditingController();

  bool _busy = false;

  // State minimal untuk lobby (Phase 2)
  int? _activeGroupId;
  String? _activeJoinCode;
  String? _activeGroupName;

  @override
  void initState() {
    super.initState();
    _rehydrateActiveGroup();
  }

  @override
  void dispose() {
    _groupNameCtrl.dispose();
    _joinCodeCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _rehydrateActiveGroup() async {
    // Jangan override state kalau lagi proses create/join/leave
    if (_busy) return;

    setState(() => _busy = true);
    try {
      final g = await _svc.getMyActiveGroup();
      if (!mounted) return;

      if (g == null) {
        setState(() {
          _activeGroupId = null;
          _activeJoinCode = null;
          _activeGroupName = null;
        });
        return;
      }

      setState(() {
        _activeGroupId = g.groupId;
        _activeJoinCode = g.joinCode;
        _activeGroupName = g.name;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memuat group aktif: $e')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createGroup() async {
    if (_busy) return;

    final name = _groupNameCtrl.text.trim();
    if (name.isEmpty) {
      _toast('Nama group tidak boleh kosong');
      return;
    }

    setState(() => _busy = true);
    try {
      final g = await _svc.createGroup(name: name);

      setState(() {
        _activeGroupId = g.id;
        _activeJoinCode = g.joinCode;
        _activeGroupName = g.name ?? name;
      });

      _toast('Create group sukses');
    } catch (e) {
      _toast('Create group gagal: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _joinGroup() async {
    if (_busy) return;

    final code = _joinCodeCtrl.text.trim().toUpperCase();
    if (code.isEmpty) {
      _toast('Join code kosong');
      return;
    }

    setState(() => _busy = true);
    try {
      final g = await _svc.joinGroup(joinCode: code);

      setState(() {
        _activeGroupId = g.id;
        _activeJoinCode = g.joinCode;
        _activeGroupName = g.name ?? 'Group';
      });

      _toast('Join group sukses');
    } catch (e) {
      _toast('Join group gagal: $e'); // ✅ perbaiki typo
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _leaveGroup() async {
    if (_busy) return;

    final groupId = _activeGroupId;
    if (groupId == null) {
      _toast('Kamu belum masuk group');
      return;
    }

    setState(() => _busy = true);
    try {
      final res = await _svc.leaveGroup(groupId: groupId);

      if (res.ok != true) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              res.message ?? 'Leave group gagal (${res.code ?? 'UNKNOWN'})',
            ),
          ),
        );
        return;
      }

      setState(() {
        _activeGroupId = null;
        _activeJoinCode = null;
        _activeGroupName = null;
      });

      _toast('Leave group sukses');
    } catch (e) {
      _toast('Leave group gagal: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inGroup = _activeGroupId != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Group Lobby'),
        actions: [
          IconButton(
            tooltip: 'Refresh status group',
            onPressed: _busy ? null : _rehydrateActiveGroup,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: AbsorbPointer(
        absorbing: _busy,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _StatusCard(
              inGroup: inGroup,
              groupId: _activeGroupId,
              groupName: _activeGroupName,
              joinCode: _activeJoinCode,
            ),
            const SizedBox(height: 16),

            // Create group
            TextField(
              controller: _groupNameCtrl,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Nama Group (Create)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: _createGroup,
              child: _busy
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Create Group'),
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            // Join group
            TextField(
              controller: _joinCodeCtrl,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Join Code (Join)',
                hintText: 'Contoh: A1B2C3',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: _joinGroup,
              child: _busy
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Join Group'),
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            // Leave group
            OutlinedButton(
              onPressed: inGroup ? _leaveGroup : null,
              child: const Text('Leave Group'),
            ),

            const SizedBox(height: 24),
            const _PhaseNote(),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final bool inGroup;
  final int? groupId;
  final String? groupName;
  final String? joinCode;

  const _StatusCard({
    required this.inGroup,
    required this.groupId,
    required this.groupName,
    required this.joinCode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Status', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(inGroup ? 'IN GROUP ✅' : 'NOT IN GROUP ❌'),
            const SizedBox(height: 8),
            if (inGroup) ...[
              Text('groupId: $groupId'),
              const SizedBox(height: 4),
              Text('name: ${groupName ?? '-'}'),
              const SizedBox(height: 4),
              Text('joinCode: ${joinCode ?? '-'}'),
            ] else
              const Text('Buat group atau join dengan join code.'),
          ],
        ),
      ),
    );
  }
}

class _PhaseNote extends StatelessWidget {
  const _PhaseNote();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Catatan: Sprint 5 Phase 2 hanya UI minimal (no realtime, no map update). '
      'Realtime lokasi anggota akan dikerjakan di sprint berikutnya.',
    );
  }
}
