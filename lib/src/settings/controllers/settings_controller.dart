import 'package:get/get.dart';

class SettingsController extends GetxController {
  // User Roles
  final selectedRole = 'Waiter'.obs;

  // Permissions
  final voidKot = false.obs;
  final applyDiscount = false.obs;
  final tableJoin = true.obs;

  // App Preferences
  final darkMode = true.obs;
  final autoLogout = true.obs;
  final selectedLanguage = 'English'.obs;

  void updateRole(String role) {
    selectedRole.value = role;
  }

  void toggleVoidKot(bool value) => voidKot.value = value;
  void toggleApplyDiscount(bool value) => applyDiscount.value = value;
  void toggleTableJoin(bool value) => tableJoin.value = value;
  void toggleDarkMode(bool value) => darkMode.value = value;
  void toggleAutoLogout(bool value) => autoLogout.value = value;
  void updateLanguage(String lang) => selectedLanguage.value = lang;

  void testConnection() {
    // Logic to test printer connection
  }
}
