import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ichef/gen/assets.gen.dart';
import 'package:ichef/src/home/controllers/coupon_controller.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';


class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor:
          Colors.transparent, // Make transparent to see glow from child
      width: Responsive.isMobile(context) ? 0.70.sw : 500.w,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(24.r)),
      ),
      child: Container(
        margin: EdgeInsets.only(
          top: 0,
          bottom: 200.h,
          left: Responsive.isMobile(context) ? 12 : 12.w,
          right: Responsive.isMobile(context) ? 12 : 12.w,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF161618), // Dark background
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24.r),
            bottomRight: Radius.circular(24.r),
          ),
          boxShadow: [
            // Layer 1
            BoxShadow(
              color: const Color(0xFFBE8AFF).withOpacity(0.10), // #BE8AFF1A
              offset: Offset(11.w, 11.h),
              blurRadius: 34.r,
              spreadRadius: 0,
            ),
            // Layer 2
            BoxShadow(
              color: const Color(
                0xFFBE8AFF,
              ).withOpacity(0.09), // #BE8AFF17 (approx)
              offset: Offset(42.w, 46.h),
              blurRadius: 62.r,
              spreadRadius: 0,
            ),
            // Layer 3
            BoxShadow(
              color: const Color(
                0xFFBE8AFF,
              ).withOpacity(0.05), // #BE8AFF0D (approx)
              offset: Offset(95.w, 103.h),
              blurRadius: 84.r,
              spreadRadius: 0,
            ),
            // Layer 4
            BoxShadow(
              color: const Color(
                0xFFBE8AFF,
              ).withOpacity(0.01), // #BE8AFF03 (approx)
              offset: Offset(169.w, 183.h),
              blurRadius: 100.r,
              spreadRadius: 0,
            ),
            // Layer 5 (Very subtle/transparent as per #BE8AFF00)
            BoxShadow(
              color: const Color(0xFFBE8AFF).withOpacity(0.0), // #BE8AFF00
              offset: Offset(264.w, 286.h),
              blurRadius: 109.r,
              spreadRadius: 0,
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Root column align left
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      // Header
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 16.h,
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/images/drawer_menu_icon.svg',
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                              width: 60.sp,
                            ),
                            SizedBox(width: 20.w),
                            SvgPicture.asset(
                              'assets/images/ichef_logo_new.svg',
                              height: Responsive.isMobile(context) ? 60.h : 80.h,
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => Get.back(),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2C2C35),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFF2C2C35),
                                    width: 5,
                                  ),
                                ),
                                padding: EdgeInsets.all(8.r),
                                child: Icon(
                                  Icons.close,
                                  color: Colors.grey,
                                  size: 60.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(color: const Color(0xFF2C2C35), height: 1.h),
                      SizedBox(height: 16.h),

                      // Menu Items
                      _buildMenuItem(
                        context,
                        title: 'Home',
                        svgPath: 'assets/images/drawer_home.svg',
                        isActive: true,
                        onTap: () {
                          CouponController();
                        },
                      ),
                      _buildMenuItem(
                        context,
                        title: 'Tables',
                        svgPath: 'assets/images/drawer_tables.svg',
                        isActive: false,
                        onTap: () => Get.toNamed('/tables'),
                      ),
                      _buildMenuItem(
                        context,
                        title: 'Kot Management',
                        svgPath: 'assets/images/drawer_kots.svg',
                        isActive: false,
                        onTap: () => Get.toNamed('/kot-management'),
                      ),
                      _buildMenuItem(
                        context,
                        title: 'Bills',
                        svgPath: 'assets/images/drawer_bills.svg',
                        isActive: Get.currentRoute == '/bill-management',
                        onTap: () => Get.toNamed('/bill-management'),
                      ),
                      _buildMenuItem(
                        context,
                        title: 'Settings',
                        svgPath: 'assets/images/drawer_settings.svg',
                        isActive: Get.currentRoute == '/settings',
                        onTap: () => Get.toNamed('/settings'),
                      ),

                      SizedBox(height: 24.h),

                      // Action Buttons
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            children: [
                              _buildActionButton(
                                'Connected',
                                Icons.print,
                                const Color(0xFF4CAF50),
                                context,
                              ),
                              SizedBox(height: 12.h),
                              _buildActionButton(
                                'Sync Data',
                                Icons.print,
                                const Color(0xFF4CAF50),
                                context,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Logout Section at bottom
              SizedBox(height: 8.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: !Responsive.isMobile(context) ? 8.h : 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: !Responsive.isMobile(context)
                        ? Colors.red
                        : const Color(0xFF1E1E24),
                    borderRadius: BorderRadius.circular(
                      !Responsive.isMobile(context) ? 40.r : 16.r,
                    ),
                    border: Responsive.isMobile(context)
                        ? Border.all(color: Colors.red.withOpacity(0.5))
                        : null,
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 12.w),
                      CircleAvatar(
                        radius: 30.r,
                        backgroundImage: const AssetImage(
                          'assets/images/user_avatar.png',
                        ),
                        backgroundColor: Colors.transparent,
                      ),
                      SizedBox(width: 30.w),
                      Text(
                        'Logout',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const Spacer(),
                      SvgPicture.asset(
                        'assets/images/drawer_logout_icon.svg',
                        width: 50.sp,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required String svgPath,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      color: isActive
          ? const Color(0xFF3F4156)
          : Colors.transparent, // Active blue/purple
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
            child: Row(
              children: [
                SvgPicture.asset(svgPath, width: 60.w, height: 60.h),
                SizedBox(width: 30.w),
                Expanded(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: Responsive.isMobile(context) ? 40.sp : 30.sp,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    String title,
    IconData icon,
    Color color,
    BuildContext context,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 20.h,
        horizontal: Responsive.isMobile(context) ? 50.w : 20.w,
      ), // Reduced padding
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Compact width
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: Responsive.isMobile(context) ? 50.sp : 30.sp,
          ), // Slightly smaller icon
          SizedBox(width: 20.w),
          Text(
            title,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: Responsive.isMobile(context)
                  ? 30.sp
                  : 20.sp, // Slightly smaller font
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
