import 'package:get/get.dart';
import 'package:ichef/src/home/controllers/coupon_controller.dart';
import 'package:ichef/src/home/controllers/home_controller.dart';
import 'package:ichef/src/product/controllers/product_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController());
    Get.lazyPut(() => ProductController());
    Get.put(CouponController());
  }
}
