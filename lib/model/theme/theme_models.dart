import 'package:json2dart_safe/json2dart.dart';

class ThemeModel {
  String coverImg;
  int themeId;
  String themeName;

  ThemeModel.fromJson(Map<String, dynamic> json)
      : coverImg = json.asString('coverImg'),
        themeId = json.asInt('themeId'),
        themeName = json.asString('themeName');

  dynamic toBean(dynamic json) => ThemeModel.fromJson(json);
}
