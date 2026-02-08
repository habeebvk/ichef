import 'package:get/get.dart';

enum KotStatus { dineIn, paymentPending, paymentSuccessful }

class KotItem {
  final String name;
  bool isChecked;

  KotItem({required this.name, this.isChecked = false});
}

class KotModel {
  final String id;
  final String table;
  final KotStatus status;
  final String tag;
  final String timeAgo;
  final List<KotItem> items;
  final RxBool isExpanded;

  KotModel({
    required this.id,
    required this.table,
    required this.status,
    required this.tag,
    required this.timeAgo,
    required this.items,
    bool isExpanded = false,
  }) : isExpanded = isExpanded.obs;
}
