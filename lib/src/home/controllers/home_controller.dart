import 'package:get/get.dart';

import 'package:flutter/material.dart';

class HomeController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  // Stats
  final activeTables = 8.obs;
  final totalTables = 12.obs;
  final pendingKots = 5.obs;
  final deliveries = 12.obs;
  final totalBills = 120.obs;
  
  // User Info
  final userName = 'User'.obs; // Placeholder
  final notificationCount = 3.obs;
}
