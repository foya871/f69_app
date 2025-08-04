import 'package:freezed_annotation/freezed_annotation.dart';

part 'classify.freezed.dart';
part 'classify.g.dart';

@freezed
class Classify with _$Classify {
  factory Classify({
    int? classifyId,
    String? classifyTitle,
  }) = _Classify;

  factory Classify.fromJson(Map<String, dynamic> json) =>
      _$ClassifyFromJson(json);
}
