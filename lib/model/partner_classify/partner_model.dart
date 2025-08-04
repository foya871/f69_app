/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-25 17:39:34
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-25 20:17:13
 * @FilePath: /f69_app/lib/src/model/partner_classify/partner_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
class PartnerModel {
  String? apkLink;
  List<int>? classifyPId;
  int? clickNum;
  String? createdAt;
  String? icon;
  String? id;
  String? innerLink;
  bool? isOpen;
  int? labelType;
  String? link;
  String? name;
  int? sortNum;
  String? startTime;
  String? stopTime;
  String? updatedAt;
  String? info;

  PartnerModel(
      {apkLink,
      classifyPId,
      clickNum,
      createdAt,
      icon,
      id,
      innerLink,
      isOpen,
      labelType,
      link,
      name,
      sortNum,
      startTime,
      stopTime,
      updatedAt,
      info});

  PartnerModel.fromJson(Map<String, dynamic> json) {
    apkLink = json['apkLink'];
    classifyPId = json['classifyPId'].cast<int>();
    clickNum = json['clickNum'];
    createdAt = json['createdAt'];
    icon = json['icon'];
    id = json['id'];
    innerLink = json['innerLink'];
    isOpen = json['isOpen'];
    labelType = json['labelType'];
    link = json['link'];
    name = json['name'];
    sortNum = json['sortNum'];
    startTime = json['startTime'];
    stopTime = json['stopTime'];
    updatedAt = json['updatedAt'];
    info = json['info'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['apkLink'] = apkLink;
    data['classifyPId'] = classifyPId;
    data['clickNum'] = clickNum;
    data['createdAt'] = createdAt;
    data['icon'] = icon;
    data['id'] = id;
    data['innerLink'] = innerLink;
    data['isOpen'] = isOpen;
    data['labelType'] = labelType;
    data['link'] = link;
    data['name'] = name;
    data['sortNum'] = sortNum;
    data['startTime'] = startTime;
    data['stopTime'] = stopTime;
    data['updatedAt'] = updatedAt;
    data['info'] = info;
    return data;
  }
}
