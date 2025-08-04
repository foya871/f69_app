import 'package:get/get.dart';

class LocalGetBuilder<T extends GetxController> extends GetBuilder<T> {
  LocalGetBuilder({
    super.key,
    super.id,
    super.init,
    required super.builder,
  }) : super(
          global: false,
          dispose: (state) => state.controller?.isClosed != true
              ? state.controller?.onDelete()
              : null,
        );
}

class NoRemoveGetBuilder<T extends GetxController> extends GetBuilder<T> {
  const NoRemoveGetBuilder({
    super.key,
    super.tag,
    super.id,
    required super.builder,
  }) : super(autoRemove: false);
}
