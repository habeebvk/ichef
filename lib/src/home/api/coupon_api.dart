import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class CouponRepository {
  Future<void> validateCoupon(String code) async {
    try {
      throw Exception('Coupon service timeout');
    } catch (e, s) {
      FirebaseCrashlytics.instance.recordError(
        e,
        s,
        reason: 'API bug: coupon validation failed',
        fatal: false,
      );
      rethrow;
    }
  }
}
