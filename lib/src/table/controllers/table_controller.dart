import 'package:get/get.dart';

enum TableStatus { free, occupied, billed }

class TableModel {
  final String id;
  final String name;
  final int capacity;
  final TableStatus status;
  final String? time;
  final List<int>? occupantCounts; // To handle things like "2 2" in T2

  TableModel({
    required this.id,
    required this.name,
    required this.capacity,
    required this.status,
    this.time,
    this.occupantCounts,
  });
}

class TableController extends GetxController {
  final tables = <TableModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockTables();
  }

  void _loadMockTables() {
    tables.value = [
      TableModel(id: '1', name: 'T1', capacity: 4, status: TableStatus.free),
      TableModel(
        id: '2',
        name: 'T2',
        capacity: 4,
        status: TableStatus.occupied,
        time: '25m',
        occupantCounts: [2, 2],
      ),
      TableModel(
        id: '3',
        name: 'T3',
        capacity: 2,
        status: TableStatus.billed,
        time: '35m',
        occupantCounts: [2],
      ),
      TableModel(id: '5', name: 'T5', capacity: 8, status: TableStatus.free),
      TableModel(id: '6', name: 'T6', capacity: 9, status: TableStatus.free),
      TableModel(id: '7', name: 'T7', capacity: 13, status: TableStatus.free),
      TableModel(id: '8', name: 'T8', capacity: 8, status: TableStatus.free),
      TableModel(id: '9', name: 'T9', capacity: 12, status: TableStatus.free),
      TableModel(id: '10', name: 'T10', capacity: 20, status: TableStatus.free),
      TableModel(id: '11', name: 'T11', capacity: 11, status: TableStatus.free),
      TableModel(id: '12', name: 'T12', capacity: 15, status: TableStatus.free),
      TableModel(id: '13', name: 'T13', capacity: 25, status: TableStatus.free),
    ];
  }
}
