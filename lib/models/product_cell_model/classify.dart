/*
 * @Author: wdz
 * @Date: 2025-06-21 15:43:29
 * @LastEditTime: 2025-06-21 18:39:18
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/models/product_cell_model/classify.dart
 */
class Classify {
  final int? classifyId;
  final String? classifyTitle;

  Classify({
    this.classifyId,
    this.classifyTitle,
  });

  factory Classify.fromJson(Map<String, dynamic> json) {
    return Classify(
      classifyId: json['classifyId'] as int?,
      classifyTitle: json['classifyTitle'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'classifyId': classifyId,
      'classifyTitle': classifyTitle,
    };
  }
}
