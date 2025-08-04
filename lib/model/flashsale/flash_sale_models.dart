import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../../utils/utils.dart';
import '../play/video_detail_model.dart';

// 秒杀商品
class FlashSaleGoodsModel {
  final String desc;
  final double flashSalePrice;
  final int goodsId;
  final FlashSaleGoodsType goodsType;
  final List<String> images;
  final int orderNo;
  final double price; // 原价
  final int productId;
  final int progress; // 20
  final int remaining; // 剩余
  final int sessionId;
  final String title;
  final int total; // 总库存

  String get cover => images.firstOrNull ?? '';
  String get flashSalePriceText => flashSalePrice.toStringAsShort();
  String get priceText => price.toStringAsShort();

  FlashSaleGoodsModel.empty() : this.fromJson({});

  FlashSaleGoodsModel.fromJson(Map<String, dynamic> json)
      : desc = json.asString('desc'),
        flashSalePrice = json.asDouble('flashSalePrice'),
        goodsId = json.asInt('goodsId'),
        goodsType = json.asInt('goodsType', FlashSaleGoodsTypeEnum.none),
        images = json.asList<String>('images') ?? [],
        orderNo = json.asInt('orderNo'),
        price = json.asDouble('price'),
        productId = json.asInt('productId'),
        progress = json.asInt('progress'),
        remaining = json.asInt('remaining'),
        sessionId = json.asInt('sessionId'),
        title = json.asString('title'),
        total = json.asInt('total');

  static dynamic toBean(dynamic json) => FlashSaleGoodsModel.fromJson(json);
}

// 秒杀场次
class FlashSaleSessionModel {
  final String endTime;
  final List<FlashSaleGoodsModel> goodsList;
  final int remainTimes; // ms
  final int sessionId;
  final String startTime;
  final FlashSaleStatus status;

  bool get isOngoing => status == FlashSaleStatusEnum.ongoing;
  bool get isFinished => status == FlashSaleStatusEnum.finished;

  FlashSaleSessionModel.empty() : this.fromJson({});

  // ignore: non_constant_identifier_names
  String get HHnn => Utils.dateFmt(endTime, ['HH', ':', 'nn']); // 时:分
  String get mmdd => Utils.dateFmt(endTime, ['mm', '-', 'dd']); // 月-日
  Duration get remainDuration => Duration(milliseconds: remainTimes);

  FlashSaleSessionModel.fromJson(Map<String, dynamic> json)
      : endTime = json.asString('endTime'),
        goodsList = json.asList<FlashSaleGoodsModel>(
                'goodsList', FlashSaleGoodsModel.toBean) ??
            [],
        remainTimes = json.asInt('remainTimes'),
        sessionId = json.asInt('sessionId'),
        startTime = json.asString('startTime'),
        status = json.asInt('status', FlashSaleStatusEnum.none);

  static dynamic toBean(dynamic json) => FlashSaleSessionModel.fromJson(json);
}

// 详情
class FlashSaleGoodsInfoModel {
  final String endTime;
  final double flashSalePrice;
  final int goodsId;
  final FlashSaleGoodsType goodsType;
  final double price;
  final int progress;
  final int remainTimes;
  final int remaining;
  final int sessionId;
  final String startTime;
  final FlashSaleStatus status;
  final int total;
  final VideoDetail? video;

  String get flashSalePriceText => flashSalePrice.toStringAsShort();
  String get priceText => flashSalePrice.toStringAsShort();

  FlashSaleGoodsInfoModel.empty() : this.fromJson({});

  Duration get remainDuration => Duration(milliseconds: remainTimes);

  FlashSaleGoodsInfoModel.fromJson(Map<String, dynamic> json)
      : endTime = json.asString('endTime'),
        flashSalePrice = json.asDouble('flashSalePrice'),
        goodsId = json.asInt('goodsId'),
        goodsType = json.asInt('goodsType'),
        price = json.asDouble('price'),
        progress = json.asInt('progress'),
        remainTimes = json.asInt('remainTimes'),
        remaining = json.asInt('remaining'),
        sessionId = json.asInt('sessionId'),
        startTime = json.asString('startTime'),
        status = json.asInt('status'),
        total = json.asInt('total'),
        video = json.asBean<VideoDetail>('video', VideoDetail.toBean);

  static dynamic toBean(dynamic json) => FlashSaleGoodsInfoModel.fromJson(json);
}
