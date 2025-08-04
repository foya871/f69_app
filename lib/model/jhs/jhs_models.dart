import 'package:json2dart_safe/json2dart.dart';
import '../../utils/extension.dart';

class JhsCollectionModel {
  final int buyScore;
  final String collectionCoverImg;
  final int collectionId;
  final String collectionName;
  final int favoriteScore;
  final bool hasBuy;
  final int incomeCount; // 已出售
  final double price;
  // final int realIncomeCount; // 这个就不解析了吧..
  final int recommendScore;
  final int userId;
  final int videoNum;

  String get priceText => price.toStringAsShort();

  JhsCollectionModel.empty() : this.fromJson({});

  JhsCollectionModel.fromJson(Map<String, dynamic> json)
      : buyScore = json.asInt('buyScore'),
        collectionCoverImg = json.asString('collectionCoverImg'),
        collectionId = json.asInt('collectionId'),
        collectionName = json.asString('collectionName'),
        favoriteScore = json.asInt('favoriteScore'),
        hasBuy = json.asBool('hasBuy'),
        incomeCount = json.asInt('incomeCount'),
        price = json.asDouble('price'),
        recommendScore = json.asInt('recommendScore'),
        userId = json.asInt('userId'),
        videoNum = json.asInt('videoNum');

  dynamic toBean(dynamic json) => JhsCollectionModel.fromJson(json);
}
