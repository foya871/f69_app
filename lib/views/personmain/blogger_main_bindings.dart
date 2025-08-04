import 'package:f69_app/views/personmain/blogger_main_controllers.dart';
import 'package:get/get.dart';

class PersonMainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonMainController>(() => PersonMainController());
  }
}
