/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-25 17:15:36
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-25 17:24:05
 * @FilePath: /f69_app/lib/src/model/partner_classify/partner_classify_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
class PartnerClassifyModel {
  int? classifyPId;
  String? createdAt;
  String? id;
  bool? isOpen;
  String? name;
  int? sortNum;
  String? updatedAt;
  int? type;

  PartnerClassifyModel(
      {classifyPId, createdAt, id, isOpen, name, sortNum, updatedAt, type});

  PartnerClassifyModel.fromJson(Map<String, dynamic> json) {
    classifyPId = json['classifyPId'];
    createdAt = json['createdAt'];
    id = json['id'];
    isOpen = json['isOpen'];
    name = json['name'];
    sortNum = json['sortNum'];
    updatedAt = json['updatedAt'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['classifyPId'] = classifyPId;
    data['createdAt'] = createdAt;
    data['id'] = id;
    data['isOpen'] = isOpen;
    data['name'] = name;
    data['sortNum'] = sortNum;
    data['updatedAt'] = updatedAt;
    data['type'] = type;
    return data;
  }
}
