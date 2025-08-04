/*
 * @Author: wdz
 * @Date: 2025-06-21 15:43:29
 * @LastEditTime: 2025-06-21 18:38:42
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/models/product_cell_model/cert_video.dart
 */
class CertVideo {
  final String? authKey;
  final List<String>? coverImg;
  final String? fileId;
  final int? playTime;
  final int? size;
  final int? type;
  final String? url;

  CertVideo({
    this.authKey,
    this.coverImg,
    this.fileId,
    this.playTime,
    this.size,
    this.type,
    this.url,
  });

  factory CertVideo.fromJson(Map<String, dynamic> json) {
    return CertVideo(
      authKey: json['authKey'] as String?,
      coverImg: (json['coverImg'] as List<dynamic>?)?.cast<String>(),
      fileId: json['fileId'] as String?,
      playTime: json['playTime'] as int?,
      size: json['size'] as int?,
      type: json['type'] as int?,
      url: json['url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'authKey': authKey,
      'coverImg': coverImg,
      'fileId': fileId,
      'playTime': playTime,
      'size': size,
      'type': type,
      'url': url,
    };
  }
}
