import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ichef/src/table/controllers/table_controller.dart';
import 'package:ichef/src/product/controllers/product_controller.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/gen/assets.gen.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/src/product/widgets/customer_details_dialog.dart';
import 'package:ichef/src/table/widgets/table_seating_dialog.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class TableOverviewScreen extends GetView<TableController> {
  const TableOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<TableController>()) {
      Get.put(TableController());
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        extendBody: true,
        drawer: const DrawerWidget(),
        body: Builder(
          builder: (context) {
            return SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    _buildHeader(context),
                    _buildTitleBar(context),
                    Expanded(child: _buildTableGrid(context)),
                  ],
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: _buildLegend(context),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },
                child: Icon(Icons.menu, color: Colors.white, size: 60.sp),
              ),
              SizedBox(width: 20.w),
              SvgPicture.asset(
                'assets/images/ichef_logo_new.svg',
                height: Responsive.isMobile(context) ? 60.h : 80.h,
              ),
            ],
          ),
          if (!Responsive.isMobile(context))
            Row(
              children: [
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
            ),
        ],
      ),
    );
  }

  Widget _buildTitleBar(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 30.w),
          GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.arrow_back_ios, color: Colors.white, size: 40.sp),
          ),
          SizedBox(width: 30.w),
          Text(
            "Table Over View",
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontSize: Responsive.isMobile(context) ? 50.sp : 30.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableGrid(BuildContext context) {
    return Obx(
      () => GridView.builder(
        padding: EdgeInsets.fromLTRB(20.r, 20.r, 20.r, 100.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: Responsive.isMobile(context) ? 3 : 4,
          crossAxisSpacing: Responsive.isMobile(context) ? 40.w : 10.w,
          mainAxisSpacing: Responsive.isMobile(context) ? 30.h : 20.h,
          childAspectRatio: Responsive.isMobile(context) ? 0.7 : 1.6,
        ),
        itemCount: controller.tables.length,
        itemBuilder: (context, index) {
          final table = controller.tables[index];
          return _buildTableCard(context, table);
        },
      ),
    );
  }

  Widget _buildTableCard(BuildContext context, TableModel table) {
    Color statusColor;
    Color backgroundColor;
    Color textColor;
    String? statusLabel;

    switch (table.status) {
      case TableStatus.free:
        statusColor = const Color(0xFF22C55E); // Green
        backgroundColor = Colors.transparent; // Dark theme bg
        textColor = const Color(0xFF22C55E);
        break;
      case TableStatus.occupied:
        statusColor = const Color(0xFF3B82F6); // Blue
        backgroundColor = const Color(0xFF3B82F6);
        textColor = Colors.white;
        statusLabel = "Occupied";
        break;
      case TableStatus.billed:
        statusColor = const Color(0xFFFF1A1A); // Red
        backgroundColor = const Color(0xFFFF1A1A);
        textColor = Colors.white;
        statusLabel = "Billed";
        break;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (table.name == "T1") {
            showDialog(
              context: context,
              barrierColor: Colors.black.withOpacity(0.5),
              builder: (context) => const TableSeatingDialog(),
            );
          } else if (table.name == "T2") {
            showDialog(
              context: context,
              builder: (context) => const CustomerDetailsDialog(),
            );
          } else if (Responsive.isMobile(context) &&
              table.status == TableStatus.free) {
            if (!Get.isRegistered<ProductController>()) {
              Get.lazyPut(() => ProductController());
            }
            final productController = Get.find<ProductController>();
            productController.tableTitle.value = "Table ${table.name}";

            Get.toNamed('/cart');
          } else if (!Responsive.isMobile(context) &&
              !["T1", "T2", "T3"].contains(table.name)) {
            // Navigate to Product Screen for other tables in Tablet/Desktop
            if (!Get.isRegistered<ProductController>()) {
              Get.lazyPut(() => ProductController());
            }
            final productController = Get.find<ProductController>();
            productController.tableTitle.value = "Table ${table.name}";
            Get.toNamed('/cart');
          } else {
            Get.back(result: table);
          }
        },
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor == Colors.transparent
                ? Colors.transparent
                : backgroundColor,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: table.status == TableStatus.free
                  ? statusColor
                  : Colors.transparent,
              width: 1.5.w,
            ),
          ),
          child: Stack(
            children: [
              // Top Center Status and Occupant Count (Mobile)
              if (Responsive.isMobile(context))
                if (table.name == "T2" || table.name == "T3")
                  Positioned(
                    top: 8.h,
                    left: 0,
                    right: 0,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (statusLabel != null)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            margin: EdgeInsets.only(bottom: 4.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.r),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              statusLabel,
                              style: GoogleFonts.montserrat(
                                color: Colors.black,
                                fontSize: Responsive.isMobile(context)
                                    ? 35.sp
                                    : 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.person_outline,
                              color: Colors.white70,
                              size: Responsive.isMobile(context)
                                  ? 40.sp
                                  : 10.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              table.occupantCounts != null
                                  ? table.occupantCounts!.join(" ")
                                  : "${table.capacity}",
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: Responsive.isMobile(context)
                                    ? 40.sp
                                    : 10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                else
                  Stack(
                    children: [
                      if (statusLabel != null)
                        Positioned(
                          top: 8.h,
                          left: 8.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25.r),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              statusLabel,
                              style: GoogleFonts.montserrat(
                                color: Colors.black,
                                fontSize: Responsive.isMobile(context)
                                    ? 35.sp
                                    : 20.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        top: 20.h,
                        right: 40.w,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.person_outline,
                              color: Colors.white70,
                              size: Responsive.isMobile(context)
                                  ? 40.sp
                                  : 20.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              table.occupantCounts != null
                                  ? table.occupantCounts!.join(" ")
                                  : "${table.capacity}",
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: Responsive.isMobile(context)
                                    ? 40.sp
                                    : 30.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
              else ...[
                // Original Layout for Tablet/Desktop
                if (statusLabel != null)
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusLabel == "Occupied" ? null : Colors.white,
                        gradient: statusLabel == "Occupied"
                            ? const RadialGradient(
                                colors: [Color(0xFF5B2B99), Color(0xFF2C2626)],
                              )
                            : null,
                        borderRadius: BorderRadius.circular(25.r),
                        border: Border.all(
                          color: statusLabel == "Occupied"
                              ? Colors.white
                              : Colors.white.withOpacity(0.2),
                          width: statusLabel == "Occupied" ? 1.w : 0.5,
                        ),
                      ),
                      child: Text(
                        statusLabel,
                        style: GoogleFonts.montserrat(
                          color: statusLabel == "Occupied"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: 20.h,
                  right: 40.w,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.person_outline,
                        color: Colors.white70,
                        size: 18.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        table.occupantCounts != null
                            ? table.occupantCounts!.join(
                                " ",
                              ) // Simplify for now
                            : "${table.capacity}",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Center Table Name
              Center(
                child: Text(
                  table.name,
                  style: GoogleFonts.montserrat(
                    color: textColor, // Green for free, White for others
                    fontSize: Responsive.isMobile(context) ? 65.sp : 40.sp,
                    fontWeight: FontWeight.w900, // Extra bold
                  ),
                ),
              ),

              // Bottom Center Time
              if (table.time != null)
                Positioned(
                  bottom: 20.h,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time,
                        color: Colors.white.withOpacity(0.8),
                        size: Responsive.isMobile(context) ? 28.sp : 15.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        table.time!,
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: Responsive.isMobile(context)
                              ? 28.sp
                              : 15.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegend(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0x1F000000), // #0000001F in Flutter
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Container(
              height: Responsive.isMobile(context) ? 120.h : 80.h,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _legendItem(context, "Free", const Color(0xFF22C55E)),
                  SizedBox(width: 20.w),
                  _legendItem(context, "Occupied", const Color(0xFF3B82F6)),
                  SizedBox(width: 20.w),
                  _legendItem(context, "Billed", const Color(0xFFFF1A1A)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _legendItem(BuildContext context, String label, Color color) {
    return Row(
      children: [
        Container(
          width: Responsive.isMobile(context) ? 45.w : 30.w,
          height: Responsive.isMobile(context) ? 30.h : 30.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        SizedBox(width: 20.w),
        Text(
          label,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontSize: Responsive.isMobile(context) ? 28.sp : 15.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
