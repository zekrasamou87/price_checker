import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/class/crud.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
  }
}
