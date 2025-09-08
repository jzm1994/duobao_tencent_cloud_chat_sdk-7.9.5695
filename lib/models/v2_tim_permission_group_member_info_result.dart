import 'package:tencent_cloud_chat_sdk/models/v2_tim_group_member_full_info.dart';

class V2TimPermissionGroupMemberInfoResult {
  String nextCursor;
  List<V2TimGroupMemberFullInfo>? memberInfoList;
  V2TimPermissionGroupMemberInfoResult({
    required this.nextCursor,
    this.memberInfoList,
  });
  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from({
      'nextCursor': nextCursor,
      'memberInfoList': memberInfoList ?? [],
    });
  }

  static V2TimPermissionGroupMemberInfoResult fromJson(Map<String, dynamic> json) {
    return V2TimPermissionGroupMemberInfoResult(
      nextCursor: json['nextCursor'] ?? '',
      memberInfoList: json['memberInfoList'] == null ? null : (json["memberInfoList"] as List<Map<String, dynamic>>).map((e) => V2TimGroupMemberFullInfo.fromJson(e)).toList(),
    );
  }
}
