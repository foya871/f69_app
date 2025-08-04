import 'package:freezed_annotation/freezed_annotation.dart';

import 'bg_img.dart';
import 'cert_video.dart';
import 'classify.dart';

part 'product_detail.freezed.dart';
part 'product_detail.g.dart';

@freezed
class ProductDetailModel with _$ProductDetailModel {
  factory ProductDetailModel({
    int? belongsId,
    List<BgImg>? bgImgs,
    int? buyNum,
    CertVideo? certVideo,
    Classify? classify,
    String? coverImg,
    DateTime? createdAt,
    String? detail,
    int? goodsType,
    String? id,
    int? price,
    int? productId,
    String? scene,
    int? sortNum,
    int? status,
    int? sumIncome,
    String? title,
    DateTime? updatedAt,
    bool? videoCert,
    bool? isLike,
  }) = _ProductDetailModel;

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailModelFromJson(json);
}
