/*
 * @Author: ziqi jhzq12345678
 * @Date: 2025-01-06 15:42:25
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-06 15:42:29
 * @FilePath: /f69_app/lib/src/model/race/home_domain.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
class HomeDomainModel {
  String? createdAt;
  String? domain;
  int? domainId;
  String? newAppPlatform;
  String? remark;
  bool? status;
  int? type;
  String? updatedAt;

  HomeDomainModel(
      {createdAt,
      domain,
      domainId,
      newAppPlatform,
      remark,
      status,
      type,
      updatedAt});

  HomeDomainModel.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    domain = json['domain'];
    domainId = json['domainId'];
    newAppPlatform = json['newAppPlatform'];
    remark = json['remark'];
    status = json['status'];
    type = json['type'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['createdAt'] = createdAt;
    data['domain'] = domain;
    data['domainId'] = domainId;
    data['newAppPlatform'] = newAppPlatform;
    data['remark'] = remark;
    data['status'] = status;
    data['type'] = type;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
