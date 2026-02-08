import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ichef/src/settings/controllers/settings_controller.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class SettingsScreenDesktop extends GetView<SettingsController> {
  const SettingsScreenDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const DrawerWidget(),
      body: SafeArea(
        child: Column(
          children: [
            _buildDesktopHeader(context),
            _buildDesktopTitleHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.r),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column
                    Expanded(
                      child: Column(
                        children: [
                          _buildDesktopUserRolesCard(),
                          SizedBox(height: 24.h),
                          _buildDesktopPrinterSettingsCard(),
                        ],
                      ),
                    ),
                    SizedBox(width: 24.w),
                    // Right Column
                    Expanded(
                      child: Column(
                        children: [
                          _buildDesktopPermissionsCard(),
                          SizedBox(height: 24.h),
                          _buildDesktopAppPreferencesCard(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Container(
      color: const Color(0xFF161618),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Builder(
                builder: (context) => InkWell(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: Icon(Icons.menu, color: Colors.white, size: 60.sp),
                ),
              ),
              SizedBox(width: 16.w),
              SvgPicture.asset(
                'assets/images/ichef_logo_new.svg',
                height: 80.h,
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF2C2C35),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      color: Colors.white,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'User #1',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF00C853).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: const Color(0xFF00C853)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.print_outlined,
                      color: const Color(0xFF00C853),
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Connected',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF00C853),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopTitleHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Icon(Icons.chevron_left, color: Colors.white, size: 30.sp),
            ),
            SizedBox(width: 24.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Settings',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Change User Priority and Roles From here',
                  style: GoogleFonts.poppins(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopUserRolesCard() {
    final roles = [
      {'title': 'Waiter', 'icon': Icons.person_outline},
      {'title': 'Supervisor', 'icon': Icons.supervisor_account_outlined},
      {'title': 'Manager', 'icon': Icons.admin_panel_settings_outlined},
    ];

    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F3E),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'User Roles',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20.h),
          ...roles.map((role) {
            return Obx(() {
              final isSelected = controller.selectedRole.value == role['title'];
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: GestureDetector(
                  onTap: () => controller.updateRole(role['title'] as String),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 14.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            )
                          : null,
                      color: isSelected ? null : const Color(0xFF3A3D4E),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          role['icon'] as IconData,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          role['title'] as String,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (isSelected) ...[
                          const Spacer(),
                          Icon(Icons.check, color: Colors.white, size: 20.sp),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            });
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildDesktopPrinterSettingsCard() {
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F3E),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Printer Settings',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20.h),
          _buildDesktopPrinterRow(
            'Kitchen Printer',
            'IP: 192.168.1.100',
            const Color(0xFFFFB572),
          ),
          SizedBox(height: 16.h),
          _buildDesktopPrinterRow(
            'Bill Printer',
            'IP: 192.168.1.101',
            const Color(0xFF3B82F6),
          ),
          SizedBox(height: 20.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 14.h),
            decoration: BoxDecoration(
              color: const Color(0xFF3A3D4E),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.refresh, color: Colors.white, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'Test Connection',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopPrinterRow(String title, String ip, Color iconColor) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3D4E),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.print_outlined, color: iconColor, size: 20.sp),
              SizedBox(width: 12.w),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                width: 8.r,
                height: 8.r,
                decoration: const BoxDecoration(
                  color: Color(0xFF2ABF86),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6.w),
              Text(
                'Connected',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF2ABF86),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(left: 32.w),
            child: Text(
              ip,
              style: GoogleFonts.poppins(
                color: Colors.white.withOpacity(0.5),
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopPermissionsCard() {
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F3E),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Permissions',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20.h),
          _buildDesktopPermissionRow(
            'Void KOT',
            Icons.cancel_outlined,
            const Color(0xFFEA4335),
            controller.voidKot,
          ),
          SizedBox(height: 12.h),
          _buildDesktopPermissionRow(
            'Apply Discount',
            Icons.percent,
            const Color(0xFF2ABF86),
            controller.applyDiscount,
          ),
          SizedBox(height: 12.h),
          _buildDesktopPermissionRow(
            'Table Join',
            Icons.table_chart_outlined,
            const Color(0xFF3B82F6),
            controller.tableJoin,
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopPermissionRow(
    String title,
    IconData icon,
    Color iconColor,
    RxBool value,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3D4E),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20.sp),
          SizedBox(width: 12.w),
          Text(
            title,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 16.sp),
          ),
          const Spacer(),
          Obx(
            () => _buildCustomToggle(value.value, onTap: () => value.toggle()),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopAppPreferencesCard() {
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F3E),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'App Preferences',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20.h),
          _buildDesktopPermissionRow(
            'Dark Mode',
            Icons.dark_mode_outlined,
            const Color(0xFF9333EA),
            controller.darkMode,
          ),
          SizedBox(height: 12.h),
          _buildDesktopPermissionRow(
            'Auto Logout',
            Icons.logout_outlined,
            const Color(0xFFEAB308),
            controller.autoLogout,
          ),
          SizedBox(height: 12.h),
          _buildDesktopLanguageRow(),
        ],
      ),
    );
  }

  Widget _buildDesktopLanguageRow() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3D4E),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.language, color: const Color(0xFF2ABF86), size: 20.sp),
              SizedBox(width: 12.w),
              Text(
                'Language',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color.fromARGB(199, 255, 255, 255),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => Text(
                    controller.selectedLanguage.value,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white.withOpacity(0.5),
                  size: 20.sp,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomToggle(bool value, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 32.w,
        height: 19.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9.5.r),
          color: value
              ? const Color(0xFF3B82F6) // Active blue from design
              : Colors.white.withOpacity(0.2), // As per SVG
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: value ? (32.w - 14.h - 2.w) : 2.w,
              top: 2.5.h,
              child: Container(
                width: 14.h,
                height: 14.h,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
