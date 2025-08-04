import 'package:freezed_annotation/freezed_annotation.dart';

part 'resource_cell_model.freezed.dart';
part 'resource_cell_model.g.dart';

@freezed
class ResourceCellModel with _$ResourceCellModel {
  factory ResourceCellModel({
    bool? blogger,
    int? classifyId,
    String? classifyTitle,
    String? coverImg,
    DateTime? createdAt,
    String? extractionCode,
    int? fakeLikes,
    bool? hasResourceLink,
    List<String>? images,
    String? info,
    bool? isLike,
    bool? isUnlock,
    String? logo,
    String? nickName,
    int? price,
    int? resourceId,
    String? resourceLink,
    String? resourcePassWord,
    int? resourcesMark,
    String? title,
    int? userId,
  }) = _ResourceCellModel;

  factory ResourceCellModel.fromJson(Map<String, dynamic> json) =>
      _$ResourceCellModelFromJson(json);
}
