import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ichef/src/bill/controllers/bill_management_controller.dart';
import 'package:ichef/src/bill/models/bill_model.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class BillManagementScreen extends GetView<BillManagementController> {
  const BillManagementScreen({super.key});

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
          : _buildTabletDesktopView(context),
    );
  }

  // --- MOBILE VIEW (ORIGINAL) ---

  Widget _buildMobileView(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161618),
      drawer: const DrawerWidget(),
      body: Builder(
        builder: (context) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  _buildMobileHeader(context),
                  _buildMobileTitleHeader(context),
                  Expanded(
                    child: Obx(
                      () => ListView.separated(
                        padding: EdgeInsets.all(24.r),
                        itemCount: controller.bills.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 16.h),
                        itemBuilder: (context, index) {
                          return _buildMobileBillCard(
                            context,
                            controller.bills[index],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context) {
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

  Widget _buildMobileTitleHeader(BuildContext context) {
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
              'Bill Management',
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

  Widget _buildMobileBillCard(BuildContext context, BillModel bill) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1D2B),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bill.id,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 60.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    bill.table,
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 40.sp,
                    ),
                  ),
                ],
              ),
              _buildMobileStatusChip(bill.status),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              _buildMobileTypeChip(bill.type),
              SizedBox(width: 12.w),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.grey, size: 30.sp),
                  SizedBox(width: 4.w),
                  Text(
                    bill.timeAgo,
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 30.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              Expanded(
                child: _buildMobileActionButton(
                  'Void',
                  Icons.cancel_outlined,
                  bill.status == BillStatus.paymentPending
                      ? const Color(0x33EF4444)
                      : const Color(0xFF2C2C35),
                  bill.status == BillStatus.paymentPending
                      ? Colors.white
                      : Colors.white.withOpacity(0.2),
                  borderColor: const Color(0xFFEF4444).withOpacity(0.2),
                  isGradient: false,
                  onTap: bill.status == BillStatus.paymentPending
                      ? () => controller.voidBill(bill)
                      : null,
                ),
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: _buildMobileActionButton(
                  'View',
                  null,
                  null,
                  Colors.white,
                  isGradient: true,
                  onTap: () => controller.viewBill(bill),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileStatusChip(BillStatus status) {
    final isPending = status == BillStatus.paymentPending;
    final color = isPending ? const Color(0xffEAB308) : const Color(0xFF90A4AE);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(60.r),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        isPending ? 'Payment Pending' : 'Settled',
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 30.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildMobileTypeChip(BillType type) {
    String label = '';
    switch (type) {
      case BillType.delivery:
        label = 'Delivery';
        break;
      case BillType.dining:
        label = 'Dining';
        break;
      case BillType.bar:
        label = 'Bar';
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF5D4037).withOpacity(0.4),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: const Color(0xFFFFB74D),
          fontSize: 30.sp,
        ),
      ),
    );
  }

  Widget _buildMobileActionButton(
    String label,
    IconData? icon,
    Color? bgColor,
    Color textColor, {
    Color? borderColor,
    required bool isGradient,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90.h,
        decoration: BoxDecoration(
          color: isGradient ? null : bgColor,
          gradient: isGradient
              ? const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          borderRadius: BorderRadius.circular(25.r),
          border: isGradient
              ? null
              : Border.all(color: borderColor ?? textColor, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: textColor, size: 30.sp),
              SizedBox(width: 8.w),
            ],
            Text(
              label,
              style: GoogleFonts.poppins(
                color: textColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- TABLET / DESKTOP VIEW (NEW DESIGN) ---

  Widget _buildTabletDesktopView(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Dark background
      drawer: const DrawerWidget(),
      body: Builder(
        builder: (context) {
          return SafeArea(
            child: Column(
              children: [
                _buildDesktopHeader(context),
                _buildDesktopTitleHeader(context),
                Expanded(
                  child: Obx(
                    () => GridView.builder(
                      padding: EdgeInsets.all(24.r),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 20.w,
                        mainAxisSpacing: 20.h,
                        childAspectRatio: 1.5,
                      ),
                      itemCount: controller.bills.length,
                      itemBuilder: (context, index) {
                        return _buildDesktopBillCard(
                          context,
                          controller.bills[index],
                        );
                      },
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

  Widget _buildDesktopHeader(BuildContext context) {
    return Container(
      color: const Color(0xFF161618), // Dark header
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
                  'Bill management',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24.sp,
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

  Widget _buildDesktopBillCard(BuildContext context, BillModel bill) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.fromLTRB(
            20.r,
            20.r,
            20.r,
            0.r,
          ), // Thinner bottom padding
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.1), // #FFFFFF1A
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withOpacity(0.1), // #FFFFFF1A
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bill.id,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18.sp, // Slightly smaller font
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2.h), // Reduced spacing
                      Text(
                        bill.table,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 13.sp, // Slightly smaller font
                        ),
                      ),
                    ],
                  ),
                  _buildDesktopStatusChip(bill.status),
                ],
              ),
              SizedBox(height: 16.h), // Reduced spacing
              Row(
                children: [
                  _buildDesktopTypeChip(bill.type),
                  SizedBox(width: 12.w), // Reduced spacing
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        color: Colors.white.withOpacity(0.5),
                        size: 16.sp, // Slightly smaller icon
                      ),
                      SizedBox(width: 6.w), // Reduced spacing
                      Text(
                        bill.timeAgo,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 13.sp, // Slightly smaller font
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20.h), // Fixed spacing instead of Spacer
              Row(
                children: [
                  Expanded(
                    child: _buildDesktopActionButton(
                      'Void',
                      Icons.cancel_outlined,
                      const Color(0xFFEF4444).withOpacity(0.1),
                      const Color(0xFFEF4444),
                      borderColor: const Color(0xFFEF4444).withOpacity(0.2),
                      isGradient: false,
                      onTap: () => controller.voidBill(bill),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildDesktopActionButton(
                      'View',
                      null,
                      null,
                      Colors.white,
                      isGradient: true,
                      onTap: () => controller.viewBill(bill),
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

  Widget _buildDesktopStatusChip(BillStatus status) {
    final color = const Color(0xFFFACC15); // Yellow-500
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        'Payment Pending',
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDesktopTypeChip(BillType type) {
    final color = const Color(0xFFFB923C); // Orange-400
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        'Kitchen',
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildDesktopActionButton(
    String label,
    IconData? icon,
    Color? bgColor,
    Color textColor, {
    Color? borderColor,
    required bool isGradient,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
          color: isGradient
              ? null
              : (bgColor ?? const Color(0xFFEF4444).withOpacity(0.1)),
          gradient: isGradient
              ? const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          borderRadius: BorderRadius.circular(16.r),
          border: isGradient
              ? null
              : Border.all(
                  color:
                      borderColor ?? const Color(0xFFEF4444).withOpacity(0.5),
                ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                color: isGradient ? Colors.white : const Color(0xFFEF4444),
                size: 18.sp,
              ),
              SizedBox(width: 8.w),
            ],
            Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
