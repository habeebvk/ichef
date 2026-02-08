import 'package:get/get.dart';
import 'package:ichef/src/kot/models/kot_model.dart';

class KotController extends GetxController {
  final kots = <KotModel>[].obs;
  final selectedFilter = 'Dining'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockKots();
  }

  void _loadMockKots() {
    kots.value = [
      KotModel(
        id: 'KOT-001',
        table: 'Table T2',
        status: KotStatus.dineIn,
        tag: 'Kitchen',
        timeAgo: '15m ago',
        items: [
          KotItem(name: 'Grilled Chicken', isChecked: true),
          KotItem(name: 'Caesar Salad', isChecked: true),
        ],
      ),
      KotModel(
        id: 'KOT-002',
        table: 'Table T2',
        status: KotStatus.dineIn,
        tag: 'Kitchen',
        timeAgo: '15m ago',
        items: [
          KotItem(name: 'Grilled Chicken'),
          KotItem(name: 'Caesar Salad'),
        ],
      ),
      KotModel(
        id: 'Emma - 004',
        table: 'Table T1',
        status: KotStatus.paymentPending,
        tag: 'Patio',
        timeAgo: '5m ago',
        items: [KotItem(name: 'Pizza Margherita')],
      ),
      KotModel(
        id: 'Mike - 005',
        table: 'Table T3',
        status: KotStatus.paymentSuccessful,
        tag: 'Lounge',
        timeAgo: '8m ago',
        items: [KotItem(name: 'Burger')],
      ),
    ];
  }

  void toggleExpansion(int index) {
    kots[index].isExpanded.toggle();
  }
}
