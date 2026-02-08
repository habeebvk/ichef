import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import 'package:ichef/src/home/controllers/home_controller.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/gen/assets.gen.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ichef/src/cart/views/cart_screen.dart';
import 'package:ichef/src/product/controllers/product_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        key: controller.scaffoldKey,
        backgroundColor: AppColors.background,
        drawerScrimColor: Colors.black.withOpacity(0.48),
        drawer: const DrawerWidget(),
        body: Stack(
          children: [
            _buildSharedBackground(context),
            Column(
              children: [
                _buildStickyHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBackgroundSection(context),
                        SizedBox(height: 24.h),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Responsive.isMobile(context)
                                ? 24.w
                                : 48.w,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 10),
                                _buildSectionTitle("Special Offers"),
                                SizedBox(height: 30.h),
                                _buildSpecialOffers(context),
                                SizedBox(height: 40.h),
                                _buildSectionTitle("Quick Links"),
                                SizedBox(height: 30.h),
                                _buildQuickLinks(context),
                                SizedBox(
                                  height: 24.h,
                                ), // Bottom padding for FAB
                              ],
                            ),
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
    );
  }

  Widget _buildBackgroundSection(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          Responsive.isMobile(context)
              ? 24.r
              : (Responsive.isTablet(context) ? 36.r : 24.r),
          0, // Top padding removed as header is separate
          Responsive.isMobile(context)
              ? 24.r
              : (Responsive.isTablet(context) ? 36.r : 24.r),
          Responsive.isMobile(context)
              ? 24.r
              : (Responsive.isTablet(context) ? 36.r : 24.r),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              _buildWelcomeSection(context),
              SizedBox(height: 20.h),
              _buildStatsGrid(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStickyHeader(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context)
                ? 24.r
                : (Responsive.isTablet(context) ? 36.r : 24.r),
            vertical: 16.r,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: _buildHeader(context),
          ),
        ),
      ),
    );
  }

  Widget _buildSharedBackground(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Transform.flip(
            flipX: true,
            child: Assets.images.dashboardBg.image(fit: BoxFit.cover),
          ),
        ),
        Container(
          height: 770.h, // Increased to cover the first grid containers
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: const Alignment(-0.8, 1.0),
              end: const Alignment(0.8, -1.0),
              colors: [
                const Color.fromRGBO(51, 51, 51, 0.8),
                const Color.fromRGBO(91, 43, 153, 0.8),
              ],
              stops: const [0.0, 0.8827],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            InkWell(
              onTap: () {
                controller.scaffoldKey.currentState?.openDrawer();
              },
              child: Icon(Icons.menu, color: Colors.white, size: 60.sp),
            ),
            SizedBox(width: 10.w),
            SvgPicture.asset(
              'assets/images/ichef_logo_new.svg',
              height: Responsive.isMobile(context) ? 60.h : 80.h,
            ),
          ],
        ),
        Row(
          children: [
            if (!Responsive.isMobile(context)) ...[
Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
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
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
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
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10, top: 10),
                  child: Icon(
                    Icons.notifications,
                    color: Colors.white,
                    size: 80.sp,
                  ),
                ),
                Obx(
                  () => controller.notificationCount.value > 0
                      ? Positioned(
                          right: 6,
                          top: -2,
                          child: Container(
                            padding: EdgeInsets.all(3.r),
                            decoration: const BoxDecoration(
                              color: Color(0xffDB0000),
                              shape: BoxShape.circle,
                            ),
                            constraints: BoxConstraints(
                              minWidth: 60.w,
                              minHeight: 60.h,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 7),
                              child: Text(
                                '${controller.notificationCount.value}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 35.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Back',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: Responsive.isMobile(context) ? 60.sp : 40.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          'Restaurant Management Dashboard',
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontSize: Responsive.isMobile(context) ? 45.sp : 25.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return GridView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: Responsive.isMobile(context)
            ? 2
            : (Responsive.isTablet(context) ? 4 : 4),
        crossAxisSpacing: 30.w,
        mainAxisSpacing: 20.h,
        childAspectRatio: Responsive.isMobile(context)
            ? 1.4
            : (Responsive.isTablet(context) ? 0.7 : 1.0),
      ),
      children: [
        Obx(
          () => _buildStatCard(
            context,
            'Active Tables',
            '${controller.activeTables.value}/${controller.totalTables.value}',
            'assets/images/tables_icon.svg',
          ),
        ),
        Obx(
          () => _buildStatCard(
            context,
            'Pending Kots',
            '${controller.pendingKots.value}',
            'assets/images/kots_icon.svg',
          ),
        ),
        Obx(
          () => _buildStatCard(
            context,
            'Deliveries',
            '${controller.deliveries.value}',
            'assets/images/delivery_icon.svg',
          ),
        ),
        Obx(
          () => _buildStatCard(
            context,
            'Total Bills',
            '${controller.totalBills.value}',
            'assets/images/bills_icon.svg',
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    String svgAsset, {
    Alignment? iconAlignment,
  }) {
    final isMobile = Responsive.isMobile(context);
    final effectiveIconAlignment =
        iconAlignment ?? (isMobile ? Alignment.center : Alignment.centerLeft);
    final alignment = isMobile
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final textAlign = isMobile ? TextAlign.center : TextAlign.left;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white, width: 1.w),
          ),
          padding: EdgeInsets.all(isMobile ? 16.r : 20.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: alignment,
            children: [
              Align(
                alignment: effectiveIconAlignment,
                child: SvgPicture.asset(
                  svgAsset,
                  width: isMobile ? 60.w : 60.w,
                  height: isMobile ? 60.h : 60.h,
                ),
              ),
              SizedBox(height: 12.h),
              Flexible(
                child: Text(
                  value,
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: isMobile ? 50.sp : 48.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: textAlign,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              SizedBox(height: 8.h),
              Flexible(
                child: Text(
                  title,
                  style: GoogleFonts.montserrat(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: isMobile ? 30.sp : 28.sp,
                  ),
                  textAlign: textAlign,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 50.sp,
        fontWeight: FontWeight.w400,
        height: 1.1, // Reduced line height
      ),
    );
  }

  Widget _buildSpecialOffers(BuildContext context) {
    final offers = [
      {
        'image': 'assets/images/special_offer_1.png',
        'name': 'Mixed Salad with Bread',
        'discount': '50% Discount',
        'description': 'On all cheese pizzas',
        'bgColor': Colors.white,
        'gradient': const LinearGradient(
          begin: Alignment(0.0, -1.0),
          end: Alignment(0.0, 1.0),
          colors: [
            Color(0xFFEBECF0),
            Color(0xFFE3E4E8),
            Color(0xFFDBDCE0),
            Color(0xFFD6D7DB),
            Color(0xFFC5C4C9),
            Color(0xFFD5D6DA),
          ],
          stops: [0.0, 0.295, 0.4601, 0.6741, 1.0, 1.0],
        ),
        'textColor': Colors.black,
        'subTextColor': Colors.black54,
        'padcolor': Colors.black,
      },
      {
        'image': 'assets/images/special_offer_2.png',
        'name': 'Mixed Salad with Bread',
        'discount': '20% Discount',
        'description': 'Include fries & coke',
        'bgColor': Colors.black,
        'textColor': Colors.white,
        'subTextColor': Colors.white70,
        'padcolor': Colors.white,
      },
    ];

    return SizedBox(
      height: Responsive.isMobile(context) ? 180.h : 220.h,
      child: ListView.separated(
        padding: EdgeInsets.zero, // Remove default padding
        scrollDirection: Axis.horizontal,
        itemCount: offers.length,
        separatorBuilder: (context, index) => SizedBox(width: 30.w),
        itemBuilder: (context, index) {
          final offer = offers[index];
          final bgColor = offer['bgColor'] as Color;
          final padcolor = offer['padcolor'] as Color;
          final textColor = offer['textColor'] as Color;
          final gradient = offer['gradient'] as LinearGradient?;

          return Container(
            width: Responsive.isMobile(context)
                ? MediaQuery.of(context).size.width * 0.8
                : MediaQuery.of(context).size.width * 0.6,
            decoration: BoxDecoration(
              color: bgColor,
              gradient: gradient,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Image.asset(
                      offer['image'] as String,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: Responsive.isMobile(context) ? 16.w : 12.w,
                      top: Responsive.isMobile(context) ? 16.h : 12.h,
                      bottom: Responsive.isMobile(context) ? 16.h : 12.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          offer['name'] as String,
                          style: GoogleFonts.poppins(
                            color: textColor,
                            fontSize: Responsive.isMobile(context)
                                ? 40.sp
                                : 32.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: Responsive.isMobile(context)
                                ? 40.w
                                : 30.w,
                            vertical: Responsive.isMobile(context) ? 6.h : 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: padcolor,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            offer['discount'] as String,
                            style: GoogleFonts.poppins(
                              color: bgColor,
                              fontSize: Responsive.isMobile(context)
                                  ? 25.sp
                                  : 20.sp,
                              fontWeight: FontWeight.w600,
                            ),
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

  Widget _buildQuickLinks(BuildContext context) {
    final links = [
      {
        'title': 'Dine-In',
        'image': Assets.images.quickLinkDineInPng,
        'color': const Color(0xFF6C5ECF),
        'subtext': 'Manage Table Orders',
      },
      {
        'title': 'Delivery',
        'image': Assets.images.quickLinkDeliveryPng,
        'color': const Color(0xFFFF7CA3),
        'subtext': 'Handle delivery orders',
      },
      {
        'title': 'KOT',
        'image': Assets.images.quickLinkKotPng,
        'color': const Color(0xFF6C5ECF),
        'subtext': 'Order tickets for the kitchen',
      },
      {
        'title': 'Bills',
        'image': Assets.images.quickLinkBillsPng,
        'color': const Color(0xFF2ABF86),
        'subtext': 'Manage bills',
      },
    ];

    final isMobile = Responsive.isMobile(context);

    return GridView.builder(
      padding: EdgeInsets.zero, // Remove default padding
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 rows for 4 items
        crossAxisSpacing: isMobile ? 30.w : 30.w,
        mainAxisSpacing: isMobile ? 20.h : 20.h,
        childAspectRatio: isMobile
            ? 0.7
            : (Responsive.isTablet(context) ? 1.5 : 1.7),
      ),
      itemCount: links.length,
      itemBuilder: (context, index) {
        final link = links[index];
        return Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1078C1), Color(0xFF5B2B99)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(isMobile ? 70.r : 30.r),
          ),
          padding: EdgeInsets.all(2.r),
          child: Container(
            decoration: BoxDecoration(
              gradient: const RadialGradient(
                center: Alignment.center,
                radius: 0.5,
                colors: [Color(0xFF363636), Color(0xFF1A1A1A)],
              ),
              borderRadius: BorderRadius.circular(isMobile ? 70.r : 30.r),
            ),
            padding: EdgeInsets.all(isMobile ? 8.r : 12.r),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: isMobile
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: (link['image'] as AssetGenImage).image(
                            width: 300.w,
                            height: 200.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            link['title'] as String,
                            style: GoogleFonts.montserrat(
                              color: Colors.white,
                              fontSize: 50.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Flexible(
                          child: Text(
                            '${link['subtext']}',
                            style: GoogleFonts.montserrat(
                              color: AppColors.textPrimary,
                              fontSize: 30.sp,
                            ),
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                        SizedBox(height: 20.h),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 2,
                          child: (link['image'] as AssetGenImage).image(
                            width: 340.w,
                            height: 300.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Flexible(
                          child: Text(
                            link['title'] as String,
                            style: GoogleFonts.montserrat(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Flexible(
                          child: Text(
                            '${link['subtext']}',
                            style: GoogleFonts.montserrat(
                              color: AppColors.textPrimary,
                              fontSize: 15.sp,
                            ),
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}
