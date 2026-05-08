import '../../../core/app_client.dart';
import 'package:minahasago_client/minahasago_client.dart';

class GroupService {
  Future<TourGroup> createGroup({required String name}) {
    return AppClient.client.group.createGroup(name: name);
  }

  Future<TourGroup> joinGroup({required String joinCode}) {
    return AppClient.client.group.joinGroup(joinCode: joinCode);
  }

  Future<LeaveGroupResult> leaveGroup({required int groupId}) {
    return AppClient.client.group.leaveGroup(groupId: groupId);
  }

  Future<MyActiveGroup?> getMyActiveGroup() {
    return AppClient.client.group.getMyActiveGroup();
  }
}
