/*
 * @Author: wdz
 * @Date: 2025-06-21 15:43:29
 * @LastEditTime: 2025-06-21 18:31:55
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/models/product_order_cell_model/product_order_cell_model.dart
 */
import '../product_detail_model/classify.dart';

class ProductOrderCellModel {
  final String? address;
  final int? belongsId;
  final int? buyNum;
  final int? buyerId;
  final String? buyerLogo;
  final String? buyerNickName;
  final Classify? classify;
  final String? contactDetails;
  final String? coverImg;
  final DateTime? createdAt;
  final int? currencyType;
  final String? detailAddress;
  final DateTime? endAt;
  final int? goodsNum;
  final String? id;
  final bool? isArrived;
  final bool? isUpShow;
  final String? name;
  final String? orderRemarkInfo;
  final int? price;
  final int? productId;
  final String? productTitle;
  final int? status;
  final String? tradeNo;
  final DateTime? updatedAt;

  ProductOrderCellModel({
    this.address,
    this.belongsId,
    this.buyNum,
    this.buyerId,
    this.buyerLogo,
    this.buyerNickName,
    this.classify,
    this.contactDetails,
    this.coverImg,
    this.createdAt,
    this.currencyType,
    this.detailAddress,
    this.endAt,
    this.goodsNum,
    this.id,
    this.isArrived,
    this.isUpShow,
    this.name,
    this.orderRemarkInfo,
    this.price,
    this.productId,
    this.productTitle,
    this.status,
    this.tradeNo,
    this.updatedAt,
  });

  factory ProductOrderCellModel.fromJson(Map<String, dynamic> json) {
    return ProductOrderCellModel(
      address: json['address'] as String?,
      belongsId: json['belongsId'] as int?,
      buyNum: json['buyNum'] as int?,
      buyerId: json['buyerId'] as int?,
      buyerLogo: json['buyerLogo'] as String?,
      buyerNickName: json['buyerNickName'] as String?,
      classify: json['classify'] != null
          ? Classify.fromJson(json['classify'] as Map<String, dynamic>)
          : null,
      contactDetails: json['contactDetails'] as String?,
      coverImg: json['coverImg'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      currencyType: json['currencyType'] as int?,
      detailAddress: json['detailAddress'] as String?,
      endAt: json['endAt'] != null
          ? DateTime.parse(json['endAt'] as String)
          : null,
      goodsNum: json['goodsNum'] as int?,
      id: json['id'] as String?,
      isArrived: json['isArrived'] as bool?,
      isUpShow: json['isUpShow'] as bool?,
      name: json['name'] as String?,
      orderRemarkInfo: json['orderRemarkInfo'] as String?,
      price: json['price'] as int?,
      productId: json['productId'] as int?,
      productTitle: json['productTitle'] as String?,
      status: json['status'] as int?,
      tradeNo: json['tradeNo'] as String?,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'belongsId': belongsId,
      'buyNum': buyNum,
      'buyerId': buyerId,
      'buyerLogo': buyerLogo,
      'buyerNickName': buyerNickName,
      'classify': classify?.toJson(),
      'contactDetails': contactDetails,
      'coverImg': coverImg,
      'createdAt': createdAt?.toIso8601String(),
      'currencyType': currencyType,
      'detailAddress': detailAddress,
      'endAt': endAt?.toIso8601String(),
      'goodsNum': goodsNum,
      'id': id,
      'isArrived': isArrived,
      'isUpShow': isUpShow,
      'name': name,
      'orderRemarkInfo': orderRemarkInfo,
      'price': price,
      'productId': productId,
      'productTitle': productTitle,
      'status': status,
      'tradeNo': tradeNo,
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}
