import 'package:json2dart_safe/json2dart.dart';

class DeductTypeModel {
  final String actUrl;
  // final int countDwon;
  // final String coverPicture;
  // final int jumpType;
  final String remark;

  DeductTypeModel.empty() : this.fromJson({});

  DeductTypeModel.fromJson(Map<String, dynamic> json)
      : actUrl = json.asString('actUrl'),
        remark = json.asString('remark');

  static dynamic toBean(dynamic json) => DeductTypeModel.fromJson(json);
}
