import 'package:get/get.dart';
import 'package:ichef/src/bill/models/bill_model.dart';

class BillManagementController extends GetxController {
  final bills = <BillModel>[
    BillModel(
      id: 'Bill - 001',
      table: 'Table T2',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '15m ago',
      items: [
        BillItem(name: 'Grilled Chicken', quantity: 2, price: 18.99),
        BillItem(name: 'Caesar Salad', quantity: 1, price: 12.99),
        BillItem(name: 'Beef Burger', quantity: 1, price: 15.99),
        BillItem(name: 'Pasta Carbonara', quantity: 1, price: 16.99),
        BillItem(name: 'Mojito', quantity: 2, price: 8.99),
      ],
    ),
    BillModel(
      id: 'Bill - 002',
      table: 'Table T5',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '10m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 003',
      table: 'Table T7',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '20m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 004',
      table: 'Table T1',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '5m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 005',
      table: 'Table T3',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '12m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 006',
      table: 'Table T8',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '18m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 007',
      table: 'Table T4',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '25m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 008',
      table: 'Table T6',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '30m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 009',
      table: 'Table T10',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '35m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 010',
      table: 'Table T12',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '40m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 011',
      table: 'Table T15',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '45m ago',
      items: [],
    ),
    BillModel(
      id: 'Bill - 012',
      table: 'Table T18',
      status: BillStatus.paymentPending,
      type: BillType.dining,
      timeAgo: '50m ago',
      items: [],
    ),
  ].obs;

  void voidBill(BillModel bill) {
    // Logic to void bill
  }

  void viewBill(BillModel bill) {
    Get.toNamed('/bill-preview', arguments: bill);
  }
}
