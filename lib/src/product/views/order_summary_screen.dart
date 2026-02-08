import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ichef/src/product/controllers/product_controller.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/gen/assets.gen.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';
import 'mobile_confirm_dialog.dart';

class OrderSummaryScreen extends GetView<ProductController> {
  const OrderSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        drawer: const DrawerWidget(),
        body: SafeArea(child: const OrderSummaryWidget()),
      ),
    );
  }
}

class OrderSummaryWidget extends GetView<ProductController> {
  final bool showHeader;
  const OrderSummaryWidget({super.key, this.showHeader = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFF555555), width: 1.w),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showHeader) ...[
              _buildHeader(context),
              _buildBreadcrumb(context),
            ],
            Expanded(
              child: Container(
                margin: Responsive.isMobile(context)
                    ? EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h)
                    : EdgeInsets.zero,
                decoration: Responsive.isMobile(context)
                    ? BoxDecoration(
                        border: Border.all(color: Colors.white, width: 1.w),
                        borderRadius: BorderRadius.circular(20.r),
                      )
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 16.h),
                      child: Text(
                        "Order Summary",
                        style: GoogleFonts.montserrat(
                          fontSize: Responsive.isMobile(context)
                              ? 60.sp
                              : 30.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: const Divider(
                        color: Color(0x1AFFFFFF),
                        thickness: 1,
                      ),
                    ),
                    _buildItemsHeader(context),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: const Divider(
                        color: Color(0x1AFFFFFF),
                        thickness: 1,
                      ),
                    ),
                    Expanded(child: Obx(() => _buildItemsList(context))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: const Divider(
                        color: Color(0x1AFFFFFF),
                        thickness: 1,
                      ),
                    ),
                    Obx(() => _buildSummarySection(context)),
                  ],
                ),
              ),
            ),
          ],
        ),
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
            child: Icon(
              Icons.menu,
              color: const Color(0xFFE7E0EC),
              size: 60.sp,
            ),
          ),
          SizedBox(width: 20.w),
          SvgPicture.asset(
            'assets/images/ichef_logo_new.svg',
            height: Responsive.isMobile(context) ? 60.h : 120.h,
          ),
          const Spacer(),
          Container(
            width: 100.w,
            height: 60.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF3B82F6).withOpacity(0.24),
                  const Color(0xFF9333EA).withOpacity(0.24),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: const Color(0x1AFFFFFF), width: 1.w),
            ),
            child: Center(
              child: Icon(
                Icons.shopping_cart_outlined,
                color: const Color(0xFF9333EA),
                size: 40.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreadcrumb(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Container(
        height: 80.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
                size: 40.sp,
              ),
            ),
            Obx(
              () => Row(
                children: [
                  Text(
                    controller.isDeliveryMode.value
                        ? "Delivery"
                        : controller.tableTitle.value,
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 50.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (controller.isDeliveryMode.value) ...[
                    SizedBox(width: 8.w),
                    SvgPicture.asset(
                      'assets/images/delivery_icon.svg',
                      width: 40.w,
                      height: 40.h,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 54.w, vertical: 16.h),
      child: Row(
        children: [
          Expanded(flex: 3, child: _headerText(context, "Item")),
          Expanded(child: Center(child: _headerText(context, "Qty"))),
          SizedBox(width: 10.w),
          Expanded(child: Center(child: _headerText(context, "Price"))),
          SizedBox(width: 10.w),
          Expanded(child: Center(child: _headerText(context, "Total"))),
        ],
      ),
    );
  }

  Widget _headerText(BuildContext context, String text) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
        color: Colors.white.withOpacity(0.6),
        fontSize: Responsive.isMobile(context) ? 30.sp : 15.sp,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildItemsList(BuildContext context) {
    if (Responsive.isMobile(context)) {
      return _buildMobileItemsList();
    }
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      itemCount: controller.cartItems.length,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        final item = controller.cartItems[index];
        final total = (item['qty'] as int) * (item['price'] as double);
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      item['name'] as String,
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        item['qty'].toString(),
                        style: GoogleFonts.montserrat(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Center(
                      child: Text(
                        (item['price'] as double).toStringAsFixed(2),
                        style: GoogleFonts.montserrat(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Center(
                      child: Text(
                        total.toStringAsFixed(2),
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: Color.fromARGB(15, 255, 255, 255),
              thickness: 1,
            ),
          ],
        );
      },
    );
  }

  Widget _buildMobileItemsList() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      itemCount: controller.cartItems.length,
      separatorBuilder: (context, index) => SizedBox(height: 24.h),
      itemBuilder: (context, index) {
        final item = controller.cartItems[index];
        final total = (item['qty'] as int) * (item['price'] as double);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  item['name'] as String,
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    item['qty'].toString(),
                    style: GoogleFonts.montserrat(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 30.sp,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    (item['price'] as double).toStringAsFixed(2),
                    style: GoogleFonts.montserrat(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 30.sp,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    total.toStringAsFixed(2),
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            ClipPath(
              clipper: WavyTopClipper(),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF333333),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(24.r),
                  ),
                ),
                padding: EdgeInsets.only(
                  top: 32.h,
                  bottom: 24.h,
                  left: 24.w,
                  right: 24.w,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 170.w,
                            child: _summaryLabel("Subtotal", context),
                          ),
                          SizedBox(
                            width: Responsive.isMobile(context) ? 270.w : 40.w,
                          ),
                          _summaryValue(
                            controller.subtotal.toStringAsFixed(2),
                            context,
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 170.w,
                            child: _summaryLabel("Tax (10%)", context),
                          ),
                          SizedBox(
                            width: Responsive.isMobile(context) ? 270.w : 40.w,
                          ),
                          _summaryValue(
                            controller.tax.toStringAsFixed(2),
                            context,
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      const Divider(color: Color(0x1AFFFFFF), thickness: 1),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 120.w,
                            child: Text(
                              "Total",
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: Responsive.isMobile(context)
                                    ? 40.sp
                                    : 30.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: Responsive.isMobile(context) ? 270.w : 40.w,
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/images/currency_symbol.svg',
                                width: 30.w,
                                height: 30.h,
                                colorFilter: const ColorFilter.mode(
                                  Color(0xFF3B82F6),
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                controller.grandTotal.toStringAsFixed(2),
                                style: GoogleFonts.montserrat(
                                  color: const Color(0xFF3B82F6),
                                  fontSize: Responsive.isMobile(context)
                                      ? 40.sp
                                      : 30.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),
                      _buildActionButtons(context),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Add this to your OrderSummaryWidget or OrderSummaryScreen
  // Replace your existing Send KOT and Hold Order buttons section with this:

  Widget _buildActionButtons(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    Widget holdButton = Container(
      height: 80.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      padding: EdgeInsets.all(1.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              // Handle Hold action
            },
            borderRadius: BorderRadius.circular(11.r),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 10.w),
                  Icon(
                    Responsive.isMobile(context)
                        ? Icons.pause_circle
                        : Icons.person_add_alt_1_outlined,
                    color: Colors.white,
                    size: Responsive.isMobile(context) ? 40.sp : 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    Responsive.isMobile(context)
                        ? 'Hold Order'
                        : 'Customer Details',
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 10.w),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    Widget confirmButton = Container(
      height: 80.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9333EA).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (Responsive.isMobile(context)) {
              Get.dialog(
                const MobileConfirmDialog(),
                barrierColor: Colors.transparent,
              );
            } else {
              // Handle confirm order for non-mobile
            }
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: Responsive.isMobile(context) ? 100.w : 0.w),
                SvgPicture.asset(
                  'assets/images/confirm_plane.svg',
                  width: 20.w,
                  height: 20.h,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Confirm Order',
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(width: Responsive.isMobile(context) ? 100.w : 0.w),
              ],
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: isMobile
          ? Row(
              children: [
                holdButton,
                SizedBox(width: 30.w),
                confirmButton,
              ],
            )
          : Column(
              children: [
                holdButton,
                SizedBox(height: 20.h),
                confirmButton,
              ],
            ),
    );
  }

  Widget _summaryLabel(String text, BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
        color: Colors.white.withOpacity(0.4),
        fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp,
      ),
    );
  }

  Widget _summaryValue(String text, BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
        color: Colors.white,
        fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class WavyTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    double waveHeight = 6.0;
    double waveWidth = 10.0;
    int waveCount = (size.width / waveWidth).ceil();

    path.moveTo(0, waveHeight);

    for (int i = 0; i < waveCount; i++) {
      path.quadraticBezierTo(
        (i * waveWidth) + (waveWidth / 4),
        0,
        (i * waveWidth) + (waveWidth / 2),
        waveHeight,
      );
      path.quadraticBezierTo(
        (i * waveWidth) + (waveWidth * 3 / 4),
        waveHeight * 2,
        (i + 1) * waveWidth,
        waveHeight,
      );
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
