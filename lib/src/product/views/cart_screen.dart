import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichef/src/product/controllers/product_controller.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/gen/assets.gen.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/src/product/views/mobile_confirm_dialog.dart';
import 'package:ichef/src/cart/widgets/add_note_dialog.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class CartScreen extends GetView<ProductController> {
  const CartScreen({super.key});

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
        body: Builder(
          builder: (context) {
            return SafeArea(
              child: Column(
                children: [
                  if (Responsive.isMobile(context)) ...[
                    _buildHeader(context),
                    _buildBreadcrumb(context),
                  ],
                  SizedBox(height: 15.h),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(24.r),
                        border: Border.all(
                          color: const Color(0xFF555555),
                          width: 1.w,
                        ),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Obx(() {
                              if (controller.cartItems.isEmpty) {
                                return Center(
                                  child: Text(
                                    "No products added",
                                    style: GoogleFonts.montserrat(
                                      color: Colors.white,
                                      fontSize: 30.sp,
                                    ),
                                  ),
                                );
                              }
                              return ListView.separated(
                                padding: EdgeInsets.all(24.r),
                                itemCount: controller.cartItems.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 16.h),
                                itemBuilder: (context, index) {
                                  final item = controller.cartItems[index];
                                  return _buildCartItem(item);
                                },
                              );
                            }),
                          ),
                          _buildSummarySection(context),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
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
          SizedBox(width: 16.w),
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
            Text(
              "Products",
              style: GoogleFonts.montserrat(
                color: Colors.white,
                fontSize: Responsive.isMobile(context) ? 50.sp : 30.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: const Color(0xCC262629),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0x1AFFFFFF)),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Item Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.asset(
                        item['image'] ?? 'assets/images/menu_item_1.png',
                        width: 200.w,
                        height: 100.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 60.w,
                            height: 60.h,
                            color: Colors.grey[800],
                            child: Icon(
                              Icons.fastfood,
                              color: Colors.white,
                              size: 24.sp,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 20.w),
                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item['name'] ?? 'Unknown Item',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.montserrat(
                                    color: Colors.white,
                                    fontSize: 36.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              // Delete Button
                              GestureDetector(
                                onTap: () => controller.removeItem(
                                  controller.cartItems.indexOf(item),
                                ),
                                child: SvgPicture.asset(
                                  'assets/images/cart_delete_red.svg',
                                  width: 50.w,
                                  height: 50.h,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              SvgPicture.asset(
                                Assets.images.currencySymbolSvg,
                                width: 20.w,
                                height: 20.h,
                                colorFilter: const ColorFilter.mode(
                                  Color(0xFF3B82F6),
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                (item['price'] as double? ?? 0.0)
                                    .toStringAsFixed(2),
                                style: GoogleFonts.montserrat(
                                  color: const Color(0xFF3B82F6),
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          if (item['note'] != null &&
                              (item['note'] as String).isNotEmpty) ...[
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  Assets.images.notesIcon,
                                  width: 30.w,
                                  height: 30.h,
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    item['note'],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.montserrat(
                                      color: const Color(0xFFDDDDDD),
                                      fontSize: 30.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Edit and Quantity
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        final index = controller.cartItems.indexOf(item);
                        Get.dialog(
                          AddNoteDialog(
                            itemIndex: index,
                            initialNote: item['note'],
                          ),
                          barrierColor: Colors.black54,
                        );
                      },
                      child: Row(
                        children: (() {
                          final hasNote =
                              item['note'] != null &&
                              (item['note'] as String).isNotEmpty;
                          final color = hasNote
                              ? const Color(0xFFF4C790)
                              : Colors.white70;
                          return [
                            Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: color, width: 1.h),
                                ),
                              ),
                              child: SvgPicture.asset(
                                Assets.images.cartEdit,
                                width: 30.w,
                                height: 30.h,
                                colorFilter: ColorFilter.mode(
                                  color,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Text(
                              hasNote ? "Edit" : "Add Notes",
                              style: GoogleFonts.montserrat(
                                color: color,
                                fontSize: 46.sp,
                              ),
                            ),
                          ];
                        })(),
                      ),
                    ),
                    const Spacer(),
                    // Quantity Control matching the SVG design
                    Container(
                      width: 500.w,
                      height: 60.h,
                      decoration: BoxDecoration(
                        color: const Color(0x1AFFFFFF),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Stack(
                        children: [
                          // Decrease Button
                          Positioned(
                            left: 50.w,
                            top: 6.h,
                            child: _qtyButton(Icons.remove, () {
                              final index = controller.cartItems.indexOf(item);
                              if (index != -1) controller.decrementQty(index);
                            }, const Color(0xFFCCCBCB)),
                          ),
                          // Quantity Display
                          Positioned(
                            left: 150.w,
                            top: 13.h,
                            child: Container(
                              width: 200.w,
                              height: 40.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: Text(
                                (item['qty'] ?? 1).toString().padLeft(2, '0'),
                                style: GoogleFonts.montserrat(
                                  color: Colors.white,
                                  fontSize: 30.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          // Increase Button
                          Positioned(
                            left: 400.w,
                            top: 6.h,
                            child: _qtyButton(Icons.add, () {
                              final index = controller.cartItems.indexOf(item);
                              if (index != -1) controller.incrementQty(index);
                            }, const Color(0xFFDAD7DA)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap, Color iconColor) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 50.w,
        height: 50.h,
        alignment: Alignment.center,
        child: Icon(icon, color: iconColor, size: 50.sp),
      ),
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    return ClipPath(
      clipper: WavyClipper(),
      child: Container(
        padding: EdgeInsets.fromLTRB(24.r, 32.r, 24.r, 24.r),
        decoration: BoxDecoration(
          color: const Color(0xFF333333), // Updated background color
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24.r)),
        ),
        child: Obx(
          () => Column(
            children: [
              _summaryRow("Subtotal", controller.subtotal.toStringAsFixed(2)),
              SizedBox(height: 12.h),
              _summaryRow("Tax (10%)", controller.tax.toStringAsFixed(2)),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: const Divider(color: Color(0xFF383838)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total",
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 40.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        Assets.images.currencySymbolSvg,
                        width: 30.w,
                        height: 30.h,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFF3B82F6),
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        controller.grandTotal.toStringAsFixed(2),
                        style: GoogleFonts.montserrat(
                          color: const Color(0xFF3B82F6),
                          fontSize: 40.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: _actionButton(
                      "Hold",
                      icon: Icon(Icons.pause, color: Colors.white, size: 40.sp),
                      isPrimary: false,
                      onTap: () {},
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _actionButton(
                      "Confirm",
                      icon: SvgPicture.asset(
                        'assets/images/confirm_plane.svg',
                        width: 30.w,
                        height: 30.h,
                      ),
                      isPrimary: true,
                      onTap: () {
                        Get.dialog(
                          const MobileConfirmDialog(),
                          barrierColor: Colors.transparent,
                        );
                      },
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

  Widget _summaryRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.montserrat(color: Colors.white70, fontSize: 30.sp),
        ),
        SizedBox(width: 350.w),
        Text(
          value,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontSize: 30.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _actionButton(
    String label, {
    required Widget icon,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 80.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: isPrimary
              ? const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                )
              : null,
          border: isPrimary ? null : Border.all(color: const Color(0xFF3B82F6)),
          color: isPrimary ? null : const Color(0xFF1E1E1E), // Fallback
        ),
        child: isPrimary
            ? Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    icon,
                    SizedBox(width: 20.w),
                    Text(
                      label,
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              )
            // For outline button with gradient border simulation
            : Container(
                margin: EdgeInsets.all(1.w), // Border width
                decoration: BoxDecoration(
                  color: const Color(0xFF2a2a2a), // Inner color
                  borderRadius: BorderRadius.circular(11.r),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      icon, // Could be gradient too if needed
                      SizedBox(width: 20.w),
                      Text(
                        label,
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class WavyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    final scale = size.width / 314;

    path.moveTo(0, 11.394 * scale);

    final coords = [
      0.0,
      7.2166,
      5.43092,
      5.63734,
      9.60736,
      5.72526,
      13.8061,
      5.81366,
      15.4258,
      0.00698189,
      19.625,
      0.00331495,
      23.8306,
      -0.000357604,
      25.4552,
      5.82142,
      29.6603,
      5.72526,
      33.7038,
      5.6328,
      35.2064,
      0.0835198,
      39.25,
      0.00331495,
      43.433,
      -0.0796554,
      45.041,
      5.79466,
      49.2242,
      5.72526,
      53.29,
      5.65781,
      54.8095,
      0.107365,
      58.875,
      0.00331495,
      63.1245,
      -0.105446,
      64.7837,
      5.87584,
      69.0326,
      5.72526,
      73.0312,
      5.58355,
      74.5012,
      0.133151,
      78.5,
      0.00331495,
      82.7269,
      -0.133926,
      84.3694,
      5.84848,
      88.5965,
      5.72526,
      92.6175,
      5.60804,
      94.1038,
      0.108467,
      98.125,
      0.00331495,
      102.33,
      -0.106642,
      103.955,
      5.82142,
      108.16,
      5.72526,
      112.204,
      5.6328,
      113.707,
      0.131797,
      117.75,
      0.00331495,
      122.021,
      -0.132427,
      123.698,
      5.9035,
      127.969,
      5.72526,
      131.945,
      5.55932,
      133.399,
      0.157576,
      137.375,
      0.00331495,
      141.624,
      -0.161512,
      143.284,
      5.87584,
      147.533,
      5.72526,
      151.531,
      5.58355,
      153,
      0.0334664,
      157,
      0.00331495,
      161.05,
      -0.0272178,
      162.557,
      5.64,
      166.607,
      5.72526,
      170.806,
      5.81366,
      172.426,
      0.0565952,
      176.625,
      0.00331495,
      180.92,
      -0.0511778,
      182.612,
      5.93147,
      186.905,
      5.72526,
      190.858,
      5.53534,
      192.295,
      0.0852587,
      196.25,
      0.00331495,
      200.344,
      -0.081507,
      201.885,
      5.69045,
      205.98,
      5.72526,
      210.134,
      5.76058,
      211.72,
      0.00702107,
      215.875,
      0.00331495,
      220.036,
      -0.000396895,
      221.627,
      5.76818,
      225.788,
      5.72526,
      229.876,
      5.68309,
      231.412,
      -0.0192215,
      235.5,
      0.00331495,
      239.55,
      0.0256426,
      241.057,
      5.64,
      245.107,
      5.72526,
      249.306,
      5.81366,
      250.926,
      0.00698189,
      255.125,
      0.00331495,
      259.331,
      -0.000357604,
      260.955,
      5.82142,
      265.16,
      5.72526,
      269.204,
      5.6328,
      270.706,
      0.0835198,
      274.75,
      0.00331495,
      278.933,
      -0.0796554,
      280.541,
      5.79466,
      284.724,
      5.72526,
      288.79,
      5.65781,
      290.309,
      0.037521,
      294.375,
      0.00331495,
      298.5,
      -0.031384,
      300.063,
      5.72526,
      304.188,
      5.72526,
      308.45,
      5.72526,
      314.0,
      7.32157,
      314.0,
      11.5839,
    ];

    for (var i = 0; i < coords.length; i += 6) {
      path.cubicTo(
        coords[i] * scale,
        coords[i + 1] * scale,
        coords[i + 2] * scale,
        coords[i + 3] * scale,
        coords[i + 4] * scale,
        coords[i + 5] * scale,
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
