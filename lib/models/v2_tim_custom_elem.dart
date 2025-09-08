import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:tencent_cloud_chat_sdk/utils/utils.dart';
import 'package:tencent_cloud_chat_sdk/models/v2_tim_elem.dart';

/// V2TimCustomElem
///
/// {@category Models}
///
class V2TimCustomElem extends V2TIMElem {
  late String? data;
  late String? desc;
  late String? extension;
  Map<String, dynamic>? dataMap;

  V2TimCustomElem({
    this.data,
    this.desc,
    this.extension,
  });

  V2TimCustomElem.fromJson(Map json) {
    json = Utils.formatJson(json);
    data = json['data'];
    desc = json['desc'];
    extension = json['extension'];
    if (json['nextElem'] != null) {
      nextElem = Utils.formatJson(json['nextElem']);
    }
    if (data?.isNotEmpty ?? false) {
      try {
        var decodeData = jsonDecode(data!);
        dataMap = decodeData?.cast<String, dynamic>();
        // ignore: empty_catches
      } catch (e) {
        debugPrint('err V2TimCustomElem.fromJson $e');
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['desc'] = desc;
    data['extension'] = extension;
    if (nextElem != null) {
      data['nextElem'] = nextElem;
    }
    return data;
  }
}
// {
//   "data":"",
//   "desc":"",
//   "extension":""
// }
