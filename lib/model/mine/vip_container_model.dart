import 'package:f69_app/model/mine/vip_card_model.dart';
import 'package:f69_app/model/mine/vip_gold_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class VipContainerModel {
  List<VipCardModel>? vipCardList;
  List<VipGoldModel>? goldVipList;

  VipContainerModel({this.vipCardList});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('vipCardList', vipCardList?.map((v) => v.toJson()).toList())
      ..put('goldVipList', goldVipList?.map((v) => v.toJson()).toList());
  }

  VipContainerModel.fromJson(Map<String, dynamic> json) {
    vipCardList = json.asList<VipCardModel>('vipCardList',
        (v) => VipCardModel.fromJson(Map<String, dynamic>.from(v)));
    goldVipList = json.asList<VipGoldModel>('goldVipList',
        (v) => VipGoldModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static VipContainerModel toBean(Map<String, dynamic> json) {
    return VipContainerModel.fromJson(json);
  }
}
