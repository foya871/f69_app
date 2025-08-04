// import 'package:f69_app/src/services/storage_service.dart';
// import 'package:get/get.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'resource_search_keyword.g.dart';

@riverpod
class ResourceSearchKeywordViewModel extends _$ResourceSearchKeywordViewModel {
  @override
  String build() => '';

  setKeyword(String keyword) {
    if (keyword.isEmpty) {
      return;
    }

    state = keyword;
  }

  void clear() {
    state = '';
  }
}
