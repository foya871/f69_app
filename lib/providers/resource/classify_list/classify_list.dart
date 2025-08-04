import 'package:f69_app/models/resource_classify_model/resource_classify_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../list/list.dart';
import '../repository.dart';

part 'classify_list.g.dart';

@riverpod
class ResourceClassifyIdVM extends _$ResourceClassifyIdVM {
  @override
  int build() => 0;

  void init(int id) {
    state = id;
  }
}

@riverpod
class ResourceClassifyListViewModel extends _$ResourceClassifyListViewModel {
  @override
  List<ResourceClassifyModel> build() => [];

  Future<void> init() async {
    final list = await ref.read(resourceRepositoryProvider).fetchClassifyList(
          page: 1,
          pageSize: 30,
        );

    if (list.isNotEmpty) {
      ref
          .read(resourceClassifyIdVMProvider.notifier)
          .init(list[0].classifyId ?? 0);
    }

    state = list;
  }
}
