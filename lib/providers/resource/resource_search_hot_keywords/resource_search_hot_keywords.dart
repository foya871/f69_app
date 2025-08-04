import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../product/repository.dart';

part 'resource_search_hot_keywords.g.dart';

@riverpod
Future<List<String>> resourceSearchHotKeywordsViewModel(
    ResourceSearchHotKeywordsViewModelRef ref) async {
  return ref.read(productsRepositoryProvider).fetchProductSearchRecemmendNams();
}

// final resourceSearchHotKeywordsProvider = FutureProvider<List<String>>((ref) async {
//   return ref.read(productsRepositoryProvider).fetchProductSearchRecemmendNams();
// });

// @riverpod
// class ResourceSearchHotKeywordsViewModel
//     extends _$ResourceSearchHotKeywordsViewModel {
//   @override
//   Future<List<String>> build() {
//     return ref
//         .read(productsRepositoryProvider)
//         .fetchProductSearchRecemmendNams();
//   }
// }
