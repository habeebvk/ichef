import 'package:get/get.dart';
import 'package:ichef/src/bill/controllers/bill_management_controller.dart';

class BillManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BillManagementController>(() => BillManagementController());
  }
}
