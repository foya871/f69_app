import 'package:f69_app/models/resource_detail_model/resource_detail_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repository.dart';

part 'detail.g.dart';

@riverpod
class ResourceDetailViewModel extends _$ResourceDetailViewModel {
  @override
  ResourceDetailModel build() {
    return ResourceDetailModel();
  }

  Future<void> init(int resourceId) async {
    final detail = await ref
        .read(resourceRepositoryProvider)
        .fetchResourceDetail(resourceId);
    state = detail;
  }

  Future<void> buy(int resourceId) async {
    await ref.read(resourceRepositoryProvider).fetchResourceBuy(resourceId);
    init(resourceId);
  }

  Future<void> like(int resourceId) async {
    await ref.read(resourceRepositoryProvider).fetchResourceLike(resourceId);
    init(resourceId);
  }

  Future<void> unlike(int resourceId) async {
    await ref.read(resourceRepositoryProvider).fetchResourceUnLike(resourceId);
    init(resourceId);
  }
}
