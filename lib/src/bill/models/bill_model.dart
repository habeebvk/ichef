import 'package:get/get.dart';

enum BillStatus { paymentPending, settled }

enum BillType { delivery, dining, bar }

class BillItem {
  final String name;
  final int quantity;
  final double price;

  BillItem({required this.name, required this.quantity, required this.price});

  double get total => quantity * price;
}

class BillModel {
  final String id;
  final String table;
  final BillStatus status;
  final BillType type;
  final String timeAgo;
  final List<BillItem> items;

  BillModel({
    required this.id,
    required this.table,
    required this.status,
    required this.type,
    required this.timeAgo,
    required this.items,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);
  double get tax => subtotal * 0.1;
  double get total => subtotal + tax;
}
