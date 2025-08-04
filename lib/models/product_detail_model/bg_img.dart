import 'package:freezed_annotation/freezed_annotation.dart';

part 'bg_img.freezed.dart';
part 'bg_img.g.dart';

@freezed
class BgImg with _$BgImg {
  factory BgImg({
    String? authKey,
    List<String>? coverImg,
    String? fileId,
    int? playTime,
    int? size,
    int? type,
    String? url,
    String? videoUrl,
    String? videoId,
  }) = _BgImg;

  factory BgImg.fromJson(Map<String, dynamic> json) => _$BgImgFromJson(json);
}
