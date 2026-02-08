import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ichef/src/kot/controllers/kot_controller.dart';
import 'package:ichef/src/kot/models/kot_model.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class KotManagementScreen extends GetView<KotController> {
  const KotManagementScreen({super.key});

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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  _buildHeader(context),
                  _buildTitleBar(context),
                  Expanded(child: _buildKotList()),
                ],
              ),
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
                _buildDesktopFilterButton(),
                Expanded(child: _buildDesktopKotGrid()),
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
            height: Responsive.isMobile(context) ? 60.h : 120.h,
          ),
        ],
      ),
    );
  }

  Widget _buildTitleBar(BuildContext context) {
    return Container(
      height: 80.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 20.w),
          GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.arrow_back_ios, color: Colors.white, size: 40.sp),
          ),
          SizedBox(width: 20.w),
          Text(
            "KOT Management",
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontSize: 50.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKotList() {
    return Obx(
      () => ListView.separated(
        padding: EdgeInsets.all(20.r),
        itemCount: controller.kots.length,
        separatorBuilder: (context, index) => SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          final kot = controller.kots[index];
          return _buildKotCard(index, kot);
        },
      ),
    );
  }

  Widget _buildKotCard(int index, KotModel kot) {
    Color statusColor;
    String statusTitle;

    switch (kot.status) {
      case KotStatus.dineIn:
        statusColor = const Color(0xFFEAB308).withOpacity(0.2);
        statusTitle = "Dine In";
        break;
      case KotStatus.paymentPending:
        statusColor = const Color(0xFFEAB308).withOpacity(0.2);
        statusTitle = "Payment Pending";
        break;
      case KotStatus.paymentSuccessful:
        statusColor = const Color(0xFFEAB308).withOpacity(0.2);
        statusTitle = "Payment Successful";
        break;
    }

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.5),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    maxLines: 2,
                    kot.id,
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 60.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 60.w,
                    vertical: 20.h,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(60.r),
                    border: Border.all(
                      color: const Color(0xFFEAB308).withOpacity(0.5),
                    ),
                  ),
                  child: Text(
                    statusTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.montserrat(
                      color: const Color(0xFFEAB308),
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              kot.table,
              style: GoogleFonts.montserrat(
                color: Colors.white70,
                fontSize: 40.sp,
              ),
            ),
            SizedBox(height: 12.h),
            Obx(
              () => Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 40.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF431407),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Text(
                      kot.tag,
                      style: GoogleFonts.montserrat(
                        color: const Color(0xFFFB923C),
                        fontSize: 30.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (kot.isExpanded.value)
                    SizedBox(width: 12.w)
                  else
                    const Spacer(),
                  Icon(Icons.access_time, color: Colors.white70, size: 30.sp),
                  SizedBox(width: 4.w),
                  Text(
                    kot.timeAgo,
                    style: GoogleFonts.montserrat(
                      color: Colors.white70,
                      fontSize: 30.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            InkWell(
              onTap: () => controller.toggleExpansion(index),
              child: Row(
                children: [
                  Text(
                    "View Items",
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Obx(
                    () => Icon(
                      kot.isExpanded.value
                          ? Icons.keyboard_arrow_left
                          : Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Obx(
              () => kot.isExpanded.value
                  ? Padding(
                      padding: EdgeInsets.only(top: 12.h),
                      child: Column(
                        children: kot.items
                            .map(
                              (item) => Padding(
                                padding: EdgeInsets.only(bottom: 8.h),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: const Color(0xFF3B82F6),
                                      size: 30.sp,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      item.name,
                                      style: GoogleFonts.montserrat(
                                        color: Colors.white,
                                        fontSize: 30.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    "Void",
                    Icons.cancel_outlined,
                    const Color(0xFFEF4444),
                  ),
                ),
                SizedBox(width: 30.w),
                Expanded(
                  child: _buildActionButton(
                    (kot.status == KotStatus.paymentPending ||
                            kot.status == KotStatus.paymentSuccessful)
                        ? "View"
                        : "Reprint",
                    (kot.status == KotStatus.paymentPending ||
                            kot.status == KotStatus.paymentSuccessful)
                        ? Icons.visibility_outlined
                        : Icons.print_outlined,
                    const Color(0xFF334155),
                    isGradient:
                        kot.status == KotStatus.paymentPending ||
                        kot.status == KotStatus.paymentSuccessful,
                    bgColor: kot.status == KotStatus.dineIn
                        ? const Color(0x1AFFFFFF)
                        : null,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    String title,
    IconData icon,
    Color color, {
    bool isGradient = false,
    Color? bgColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 30.h),
      decoration: BoxDecoration(
        color: isGradient ? null : (bgColor ?? color.withOpacity(0.1)),
        gradient: isGradient
            ? const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )
            : null,
        borderRadius: BorderRadius.circular(25.r),
        border: isGradient ? null : Border.all(color: color),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 30.sp),
          SizedBox(width: 8.w),
          Text(
            title,
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontSize: 30.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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
                height: Responsive.isMobile(context) ? 60.h : 80.h,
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
              child: Icon(Icons.chevron_left, color: Colors.white, size: Responsive.isMobile(context) ? 40.sp : 30.sp),
            ),
            SizedBox(width: 24.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KOT Management',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: Responsive.isMobile(context) ? 50.sp : 30.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Select items to add to order',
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

  Widget _buildDesktopFilterButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        children: [
          Expanded(
            child: Obx(
              () => GestureDetector(
                onTap: () => controller.selectedFilter.value = 'Dining',
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(
                    color: controller.selectedFilter.value == 'Dining'
                        ? null
                        : const Color(0xFFFFFFFF).withOpacity(0.05),
                    gradient: controller.selectedFilter.value == 'Dining'
                        ? const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      'Dining',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Obx(
              () => GestureDetector(
                onTap: () => controller.selectedFilter.value = 'Takeaway',
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(
                    color: controller.selectedFilter.value == 'Takeaway'
                        ? null
                        : const Color(0xFFFFFFFF).withOpacity(0.05),
                    gradient: controller.selectedFilter.value == 'Takeaway'
                        ? const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      'Takeaway',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Obx(
              () => GestureDetector(
                onTap: () => controller.selectedFilter.value = 'Delivery',
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(
                    color: controller.selectedFilter.value == 'Delivery'
                        ? null
                        : const Color(0xFFFFFFFF).withOpacity(0.05),
                    gradient: controller.selectedFilter.value == 'Delivery'
                        ? const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      'Delivery',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopKotGrid() {
    return Obx(
      () => GridView.builder(
        padding: EdgeInsets.all(24.r),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 24.w,
          mainAxisSpacing: 24.h,
          childAspectRatio: 1.1,
        ),
        itemCount: controller.kots.length,
        itemBuilder: (context, index) {
          final kot = controller.kots[index];
          return _buildDesktopKotCard(index, kot);
        },
      ),
    );
  }

  Widget _buildDesktopKotCard(int index, KotModel kot) {
    Color statusColor;
    String statusTitle;
    Color statusBorderColor;
    Color statusTextColor;

    switch (kot.status) {
      case KotStatus.dineIn:
        statusColor = const Color(0xFFEAB308).withOpacity(0.2);
        statusBorderColor = const Color(0xFFEAB308);
        statusTextColor = const Color(0xFFEAB308);
        statusTitle = "Dine In";
        break;
      case KotStatus.paymentPending:
        statusColor = const Color(0xFF10B981).withOpacity(0.2);
        statusBorderColor = const Color(0xFF10B981);
        statusTextColor = const Color(0xFF10B981);
        statusTitle = "Take away";
        break;
      case KotStatus.paymentSuccessful:
        statusColor = const Color(0xFF10B981).withOpacity(0.2);
        statusBorderColor = const Color(0xFF10B981);
        statusTextColor = const Color(0xFF10B981);
        statusTitle = "Delivery";
        break;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.05), // #FFFFFF0D
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withOpacity(0.1), // #FFFFFF1A
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // KOT ID and Status Badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    kot.id,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: statusBorderColor),
                    ),
                    child: Text(
                      statusTitle,
                      style: GoogleFonts.poppins(
                        color: statusTextColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              // Table Name
              Text(
                kot.table,
                style: GoogleFonts.poppins(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 10.h),
              // Kitchen Tag and Time
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF431407),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      kot.tag,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFFB923C),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Icon(Icons.access_time, color: Colors.white70, size: 14.sp),
                  SizedBox(width: 4.w),
                  Text(
                    kot.timeAgo,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              // Items Label
              Text(
                'Items:',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              // Items List (show first 2)
              ...kot.items
                  .take(2)
                  .map(
                    (item) => Padding(
                      padding: EdgeInsets.only(bottom: 3.h),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: const Color(0xFF3B82F6),
                            size: 14.sp,
                          ),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text(
                              item.name,
                              style: GoogleFonts.poppins(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 13.sp,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              const Spacer(),
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFFFF).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.print_outlined,
                            color: Colors.white,
                            size: 18.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Reprint',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: const Color(0xFFEF4444)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.cancel_outlined,
                            color: Colors.white,
                            size: 18.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Void',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
