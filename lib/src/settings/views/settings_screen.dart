import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichef/src/settings/controllers/settings_controller.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Responsive.isMobile(context)
          ? _buildMobileView(context)
          : _buildDesktopView(context),
    );
  }

  // --- MOBILE VIEW ---
  Widget _buildMobileView(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const DrawerWidget(),
      body: Builder(
        builder: (context) {
          return SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                _buildTitleHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(24.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle('User Roles'),
                        SizedBox(height: 16.h),
                        _buildUserRoles(),
                        SizedBox(height: 32.h),
                        _buildPermissionsContent(),
                        SizedBox(height: 32.h),
                        _buildCard(
                          title: 'App Preferences',
                          children: _buildAppPreferencesContent(),
                        ),
                        SizedBox(height: 32.h),
                        _buildCard(
                          title: 'Printer Settings',
                          children: _buildPrinterSettingsContent(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- DESKTOP VIEW ---
  Widget _buildDesktopView(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const DrawerWidget(),
      body: Builder(
        builder: (context) {
          return SafeArea(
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
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Row(
        children: [
          InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Icon(Icons.menu, color: Colors.white, size: 60.sp),
          ),
          SizedBox(width: 16.w),
          SvgPicture.asset(
            'assets/images/ichef_logo_new.svg',
            height: Responsive.isMobile(context) ? 60.h : 80.h,
          ),
        ],
      ),
    );
  }

  Widget _buildTitleHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: Container(
        height: 80.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Icon(Icons.chevron_left, color: Colors.white, size: 60.sp),
            ),
            SizedBox(width: 20.w),
            Text(
              'Settings',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 50.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        SizedBox(width: 20.r),
        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 43.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildUserRoles() {
    final roles = [
      {
        'title': 'Waiter',
        'icon': SvgPicture.asset(
          'assets/images/waiter_icon.svg',
          width: 30.sp,
          height: 40.sp,
        ),
      },
      {
        'title': 'Supervisor',
        'icon': SvgPicture.asset(
          'assets/images/supervisor_icon.svg',
          width: 20.w,
          height: 30.h,
        ),
      },
      {
        'title': 'Admin',
        'icon': SvgPicture.asset(
          'assets/images/admin_icon.svg',
          width: 20.w,
          height: 30.h,
        ),
      },
    ];

    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: roles.length,
        separatorBuilder: (context, index) => SizedBox(width: 20.w),
        itemBuilder: (context, index) {
          final role = roles[index];
          return Obx(() {
            final isSelected = controller.selectedRole.value == role['title'];
            return GestureDetector(
              onTap: () => controller.updateRole(role['title'] as String),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 60.w),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                      : null,
                  color: isSelected ? null : const Color(0x0DFFFFFF),
                  borderRadius: BorderRadius.circular(25.r),
                  border: isSelected
                      ? null
                      : Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Row(
                  children: [
                    role['icon'] as Widget,
                    SizedBox(width: 20.w),
                    Text(
                      role['title'] as String,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 40.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isSelected) ...[
                      SizedBox(width: 8.w),
                      Icon(Icons.check, color: Colors.white, size: 50.sp),
                    ],
                  ],
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildPermissionsContent() {
    return _buildCard(
      title: 'Permissions',
      children: [
        _buildSwitchRow(
          'Void KOT',
          Icon(
            Icons.cancel_outlined,
            color: const Color(0xFFEA4335),
            size: 50.sp,
          ),
          controller.voidKot,
          (val) => controller.toggleVoidKot(val),
        ),
        _buildSwitchRow(
          'Apply Discount',
          Icon(Icons.percent, color: const Color(0xFF2ABF86), size: 50.sp),
          controller.applyDiscount,
          (val) => controller.toggleApplyDiscount(val),
        ),
        _buildSwitchRow(
          'Table Join',
          SvgPicture.asset(
            'assets/images/table_join_icon.svg',
            width: 50.sp,
            height: 50.sp,
          ),
          controller.tableJoin,
          (val) => controller.toggleTableJoin(val),
        ),
      ],
    );
  }

  List<Widget> _buildAppPreferencesContent() {
    return [
      _buildSwitchRow(
        'Dark Mode',
        SvgPicture.asset(
          'assets/images/dark_mode_icon.svg',
          width: 50.sp,
          height: 50.sp,
        ),
        controller.darkMode,
        (val) => controller.toggleDarkMode(val),
      ),
      _buildSwitchRow(
        'Auto Logout',
        SvgPicture.asset(
          'assets/images/auto_logout_icon.svg',
          width: 50.sp,
          height: 50.sp,
        ),
        controller.autoLogout,
        (val) => controller.toggleAutoLogout(val),
      ),
      _buildDropdownRow(
        'Language',
        SvgPicture.asset(
          'assets/images/language_icon.svg',
          width: 50.sp,
          height: 50.sp,
        ),
        controller.selectedLanguage,
      ),
    ];
  }

  List<Widget> _buildPrinterSettingsContent() {
    return [
      _buildPrinterInfo(
        'Kitchen Printer',
        Icons.print_outlined,
        const Color(0xFFFFB572),
        'IP: 192.168.1.100',
      ),
      SizedBox(height: 16.h),
      _buildPrinterInfo(
        'Bill Printer',
        Icons.print_outlined,
        const Color(0xFF3B82F6),
        'IP: 192.168.1.101',
      ),
      SizedBox(height: 24.h),
      _buildTestConnectionButton(),
    ];
  }

  Widget _buildCard({required String title, required List<Widget> children}) {
    return Container(
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F3E),
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          _buildSectionTitle(title),
          SizedBox(height: 26.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchRow(
    String title,
    Widget icon,
    RxBool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 35.h),
        decoration: BoxDecoration(
          color: const Color(0x0DFFFFFF),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Row(
          children: [
            SizedBox(width: 30.r),
            icon,
            SizedBox(width: 24.w),
            Text(
              title,
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 40.sp),
            ),
            const Spacer(),
            Obx(
              () => _buildCustomToggle(
                value.value,
                onTap: () => onChanged(!value.value),
              ),
            ),
            SizedBox(width: 30.w),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomToggle(bool value, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 80.w,
        height: 35.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          color: value
              ? const Color(0xFF3B82F6) // Active blue from design
              : Colors.white.withOpacity(0.2), // As per SVG
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: value ? (80.w - 26.h - 4.w) : 4.w,
              top: 4.5.h,
              child: Container(
                width: 26.h,
                height: 26.h,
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

  Widget _buildDropdownRow(String title, Widget icon, RxString selectedValue) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: const Color(0x0DFFFFFF),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Row(
              children: [
                SizedBox(width: 30.r),
                icon,
                SizedBox(width: 30.w),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 40.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: const Color(0x1AFFFFFF),
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Text(
                        selectedValue.value,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 40.sp,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white70,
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

  Widget _buildPrinterInfo(
    String title,
    IconData icon,
    Color iconColor,
    String ip,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: const Color(0x0DFFFFFF),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          Row(
            children: [
              SizedBox(width: 30.r),
              Icon(icon, color: iconColor, size: 40.sp),
              SizedBox(width: 16.w),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Container(
                    width: 8.r,
                    height: 8.r,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2ABF86),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Connected',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF2ABF86),
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 20.w),
                ],
              ),
            ],
          ),
          SizedBox(height: 25.h),
          Padding(
            padding: EdgeInsets.only(left: 60.w),
            child: Text(
              ip,
              style: GoogleFonts.poppins(
                color: Colors.white38,
                fontSize: 27.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestConnectionButton() {
    return GestureDetector(
      onTap: () => controller.testConnection(),
      child: Container(
        width: double.infinity,
        height: 70.h,
        decoration: BoxDecoration(
          color: const Color(0x1AFFFFFF),
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/images/test_connection_icon.svg',
              width: 30.sp,
              height: 30.sp,
            ),
            SizedBox(width: 12.w),
            Text(
              'Test Connection',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- DESKTOP VIEW METHODS ---

  Widget _buildDesktopHeader(BuildContext context) {
    return Container(
      color: const Color(0xFF161618),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Icon(Icons.menu, color: Colors.white, size: 60.sp),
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
              child: Icon(Icons.chevron_left, color: Colors.white, size: 32.sp),
            ),
            SizedBox(width: 24.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Settings',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24.sp,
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
      {
        'title': 'Waiter',
        'icon': SvgPicture.asset(
          'assets/images/waiter_desktop_icon.svg',
          width: 20.sp,
          height: 20.sp,
        ),
      },
      {
        'title': 'Supervisor',
        'icon': SvgPicture.asset(
          'assets/images/supervisor_desktop_icon.svg',
          width: 20.sp,
          height: 20.sp,
        ),
      },
      {
        'title': 'Manager',
        'icon': SvgPicture.asset(
          'assets/images/manager_desktop_icon.svg',
          width: 20.sp,
          height: 20.sp,
        ),
      },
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
          ...roles
              .map(
                (role) => Obx(() {
                  final isSelected =
                      controller.selectedRole.value == role['title'];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: GestureDetector(
                      onTap: () =>
                          controller.updateRole(role['title'] as String),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 14.h,
                        ),
                        decoration: BoxDecoration(
                          gradient: isSelected
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF3B82F6),
                                    Color(0xFF9333EA),
                                  ],
                                )
                              : null,
                          color: isSelected ? null : const Color(0xFF3A3D4E),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            role['icon'] as Widget,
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
                              Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              )
              .toList(),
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

  Widget _buildDesktopPermissionRowWithWidget(
    String title,
    Widget iconWidget,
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
          iconWidget,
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
          _buildDesktopPermissionRowWithWidget(
            'Dark Mode',
            SvgPicture.asset(
              'assets/images/dark_mode_desktop_icon.svg',
              width: 20.sp,
              height: 20.sp,
            ),
            controller.darkMode,
          ),
          SizedBox(height: 12.h),
          _buildDesktopPermissionRowWithWidget(
            'Auto Logout',
            SvgPicture.asset(
              'assets/images/auto_logout_desktop_icon.svg',
              width: 20.sp,
              height: 20.sp,
            ),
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
              SvgPicture.asset(
                'assets/images/language_desktop_icon.svg',
                width: 20.sp,
                height: 20.sp,
              ),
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
              color: const Color(0xFF2C2F3E),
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
}
