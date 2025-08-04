import 'package:f69_app/services/storage_service.dart';
import 'package:get/get.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'resource_search_keywords.g.dart';

@riverpod
class ResourceSearchKeywordsViewModel
    extends _$ResourceSearchKeywordsViewModel {
  /// 缓存到Storage
  Future<void> _cache(String keywords) async {
    return Get.find<StorageService>().setResourceSearchHistory(keywords);
  }

  @override
  List<String> build() => Get.find<StorageService>().resourceSearchHistory;

  void addOneMore(String keywords) {
    _cache(keywords);

    final newList = [keywords, ...state];

    state = newList.toSet().toList();
  }

  Future<void> clear() async {
    await Get.find<StorageService>().deleteResourceSearchHistory();
    state = [];
  }
}
