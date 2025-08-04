import '../product_detail_model/bg_img.dart';
import '../product_detail_model/cert_video.dart';
import '../product_detail_model/classify.dart';

class ProductCellModel {
  final int? belongsId;
  final List<BgImg>? bgImgs;
  final int? buyNum;
  final CertVideo? certVideo;
  final Classify? classify;
  final String? coverImg;
  final DateTime? createdAt;
  final String? detail;
  final int? goodsType;
  final String? id;
  final int? price;
  final int? productId;
  final String? scene;
  final int? sortNum;
  final int? status;
  final int? sumIncome;
  final String? title;
  final DateTime? updatedAt;
  final bool? videoCert;

  ProductCellModel({
    this.belongsId,
    this.bgImgs,
    this.buyNum,
    this.certVideo,
    this.classify,
    this.coverImg,
    this.createdAt,
    this.detail,
    this.goodsType,
    this.id,
    this.price,
    this.productId,
    this.scene,
    this.sortNum,
    this.status,
    this.sumIncome,
    this.title,
    this.updatedAt,
    this.videoCert,
  });

  factory ProductCellModel.fromJson(Map<String, dynamic> json) {
    return ProductCellModel(
      belongsId: json['belongsId'] as int?,
      bgImgs: (json['bgImgs'] as List<dynamic>?)
          ?.map((e) => BgImg.fromJson(e as Map<String, dynamic>))
          .toList(),
      buyNum: json['buyNum'] as int?,
      certVideo: json['certVideo'] != null
          ? CertVideo.fromJson(json['certVideo'] as Map<String, dynamic>)
          : null,
      classify: json['classify'] != null
          ? Classify.fromJson(json['classify'] as Map<String, dynamic>)
          : null,
      coverImg: json['coverImg'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      detail: json['detail'] as String?,
      goodsType: json['goodsType'] as int?,
      id: json['id'] as String?,
      price: json['price'] as int?,
      productId: json['productId'] as int?,
      scene: json['scene'] as String?,
      sortNum: json['sortNum'] as int?,
      status: json['status'] as int?,
      sumIncome: json['sumIncome'] as int?,
      title: json['title'] as String?,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      videoCert: json['videoCert'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'belongsId': belongsId,
      'bgImgs': bgImgs?.map((e) => e.toJson()).toList(),
      'buyNum': buyNum,
      'certVideo': certVideo?.toJson(),
      'classify': classify?.toJson(),
      'coverImg': coverImg,
      'createdAt': createdAt?.toIso8601String(),
      'detail': detail,
      'goodsType': goodsType,
      'id': id,
      'price': price,
      'productId': productId,
      'scene': scene,
      'sortNum': sortNum,
      'status': status,
      'sumIncome': sumIncome,
      'title': title,
      'updatedAt': updatedAt?.toIso8601String(),
      'videoCert': videoCert,
    };
  }
}
