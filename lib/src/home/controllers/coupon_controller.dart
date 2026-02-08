import 'package:get/get.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class CouponController extends GetxController {
  void applyCoupon(String code) {
    try {
      if (code != 'SAVE10') {
        throw Exception('Invalid coupon logic');
      }
    } catch (e, s) {
      FirebaseCrashlytics.instance.recordError(
        e,
        s,
        reason: 'Custom bug: invalid coupon logic',
        fatal: false,
      );

      Get.snackbar('Error', 'Invalid coupon');
    }
  }
}
