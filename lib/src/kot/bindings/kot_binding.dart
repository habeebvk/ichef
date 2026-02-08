import 'package:get/get.dart';
import 'package:ichef/src/kot/controllers/kot_controller.dart';

class KotBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KotController>(() => KotController());
  }
}
