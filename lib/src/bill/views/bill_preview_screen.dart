import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichef/src/bill/models/bill_model.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';

class BillPreviewScreen extends StatefulWidget {
  const BillPreviewScreen({super.key});

  @override
  State<BillPreviewScreen> createState() => _BillPreviewScreenState();
}

class _BillPreviewScreenState extends State<BillPreviewScreen> {
  bool isSplitExpanded = false;
  bool isApplyExpanded = false;
  int splitCount = 1;
  int selectedDiscount = 0;

  @override
  Widget build(BuildContext context) {
    final BillModel? bill = Get.arguments as BillModel?;
    if (bill == null) {
      return const Scaffold(
        body: Center(
          child: Text('No Bill Data', style: TextStyle(color: Colors.white)),
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Responsive.isMobile(context)
          ? _buildMobileView(context, bill)
          : _buildTabletDesktopView(context, bill),
    );
  }

  // --- MOBILE VIEW ---

  Widget _buildMobileView(BuildContext context, BillModel bill) {
    return Scaffold(
      backgroundColor: const Color(0xFF161618),
      drawer: const DrawerWidget(),
      body: Builder(
        builder: (context) {
          return SafeArea(
            child: Column(
              children: [
                _buildMobileHeader(context),
                _buildMobileTitleHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(24.r),
                    child: _buildMobileBillPreviewCard(context, bill),
                  ),
                ),
              ],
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
            SizedBox(width: 16.w),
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

  Widget _buildMobileBillPreviewCard(BuildContext context, BillModel bill) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFF1F212A),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bill Preview',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 60.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    bill.table,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 30.sp,
                    ),
                  ),
                  Text(
                    'Bill #B-00234',
                    style: GoogleFonts.poppins(
                      color: Colors.white38,
                      fontSize: 30.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _buildItemsTable(bill),
          SizedBox(height: 24.h),
          _buildSummary(bill),
          SizedBox(height: 24.h),
          Column(
            children: [
              if (isApplyExpanded)
                _buildExpandedApplySection()
              else
                _buildSimpleDropdown(
                  'Apply %',
                  onTap: () => setState(() {
                    isApplyExpanded = true;
                    isSplitExpanded = false;
                  }),
                ),
              SizedBox(height: 16.h),
              if (isSplitExpanded)
                _buildExpandedSplitSection()
              else
                _buildSimpleDropdown(
                  'Split',
                  onTap: () => setState(() {
                    isSplitExpanded = true;
                    isApplyExpanded = false;
                  }),
                ),
            ],
          ),
          SizedBox(height: 32.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    'AED',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF3B82F6),
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    bill.total.toStringAsFixed(2),
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF3B82F6),
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _buildPrintButton(),
        ],
      ),
    );
  }

  // --- TABLET / DESKTOP VIEW ---

  Widget _buildTabletDesktopView(BuildContext context, BillModel bill) {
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column: Split Bill, Apply Discount, Printer Status
                      Expanded(
                        flex: 1,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(24.w, 0, 12.w, 24.h),
                          child: Column(
                            children: [
                              _buildDesktopSplitCard(),
                              SizedBox(height: 24.h),
                              _buildDesktopDiscountCard(),
                              SizedBox(height: 24.h),
                              _buildDesktopPrinterStatusCard(),
                            ],
                          ),
                        ),
                      ),
                      // Right Column: Bill Preview
                      Expanded(
                        flex: 1,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(12.w, 0, 24.w, 24.h),
                          child: _buildDesktopBillPreviewCard(bill),
                        ),
                      ),
                    ],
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
              child: Icon(Icons.chevron_left, color: Colors.white, size: 32.sp),
            ),
            SizedBox(width: 24.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Bill Management',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: Responsive.isMobile(context) ? 50.sp : 30.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    SvgPicture.asset(
                      'assets/images/delivery_icon.svg',
                      width: 28.w,
                      height: 28.h,
                    ),
                  ],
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

  Widget _buildDesktopSplitCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.r),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Split Bill',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDesktopControlButton(
                    Icons.remove,
                    onTap: () {
                      if (splitCount > 1) setState(() => splitCount--);
                    },
                  ),
                  Column(
                    children: [
                      Text(
                        '$splitCount',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Split ways',
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  _buildDesktopControlButton(
                    Icons.add,
                    onTap: () {
                      setState(() => splitCount++);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopDiscountCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.r),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Apply Discount',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [5, 10, 15, 20].map((val) {
                  final isSelected = selectedDiscount == val;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: GestureDetector(
                        onTap: () => setState(() => selectedDiscount = val),
                        child: Container(
                          height: 48.h,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white.withOpacity(0.2)
                                : const Color(0xFFFFFFFF).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '$val%',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 16.h),
              Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                alignment: Alignment.center,
                child: Text(
                  '0',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopPrinterStatusCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.r),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Printer Status',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.h),
              _buildPrinterStatusRow('Kitchen Printer', true),
              SizedBox(height: 12.h),
              _buildPrinterStatusRow('Bill Printer', true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrinterStatusRow(String label, bool isConnected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.print_outlined,
                color: const Color(0xFF00C853),
                size: 20.sp,
              ),
              SizedBox(width: 12.w),
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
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
    );
  }

  Widget _buildDesktopBillPreviewCard(BillModel bill) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(32.r),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bill Preview',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        bill.table,
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 14.sp,
                        ),
                      ),
                      Text(
                        'Bill #B-00234',
                        style: GoogleFonts.poppins(
                          color: Colors.white.withOpacity(0.3),
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              _buildItemsTable(bill),
              SizedBox(height: 32.h),
              const Divider(color: Colors.white10),
              SizedBox(height: 24.h),
              _buildSummary(bill),
              SizedBox(height: 32.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'AED',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF3B82F6),
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        bill.total.toStringAsFixed(2),
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF3B82F6),
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              _buildPrintButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopControlButton(
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56.w,
        height: 48.h,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF).withOpacity(0.1), // #FFFFFF1A
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(icon, color: Colors.white, size: 24.sp),
      ),
    );
  }

  // --- REUSED COMPONENTS ---

  Widget _buildItemsTable(BillModel bill) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(flex: 3, child: _buildTableHeader('Item')),
            Expanded(child: Center(child: _buildTableHeader('Qty'))),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: _buildTableHeader('Price'),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: _buildTableHeader('Total'),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        ...bill.items.map(
          (item) => Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    item.name,
                    style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 30.sp,
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      item.quantity.toString(),
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 30.sp,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      item.price.toStringAsFixed(2),
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 30.sp,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      item.total.toStringAsFixed(2),
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 30.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        color: Colors.white38,
        fontSize: Responsive.isMobile(context) ? 40.sp : 20.sp,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSummary(BillModel bill) {
    return Column(
      children: [
        _buildSummaryRow('Subtotal', bill.subtotal),
        SizedBox(height: 12.h),
        _buildSummaryRow('Tax (10%)', bill.tax),
      ],
    );
  }

  Widget _buildSummaryRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white.withOpacity(0.5),
            fontSize: 20.sp,
          ),
        ),
        Text(
          value.toStringAsFixed(2),
          style: GoogleFonts.poppins(
            color: Colors.white.withOpacity(0.7),
            fontSize: 20.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildPrintButton() {
    return Container(
      width: double.infinity,
      height: 64.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.print_outlined, color: Colors.white, size: 40.sp),
          SizedBox(width: 12.w),
          Text(
            'Print Bill',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleDropdown(String label, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedSplitSection() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFF1F212A),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Split Bill',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => isSplitExpanded = false),
                child: Icon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 60.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMobileControlButton(
                Icons.remove,
                onTap: () {
                  if (splitCount > 1) setState(() => splitCount--);
                },
              ),
              SizedBox(width: 200.w),
              Column(
                children: [
                  Text(
                    '$splitCount',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 70.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Split ways',
                    style: GoogleFonts.poppins(
                      color: Colors.white38,
                      fontSize: 30.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 200.w),
              _buildMobileControlButton(
                Icons.add,
                onTap: () {
                  setState(() => splitCount++);
                },
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  Widget _buildExpandedApplySection() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFF1F212A),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Apply %',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => isApplyExpanded = false),
                child: Icon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 30.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildMobileControlButton(
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130.w,
        height: 70.h,
        decoration: BoxDecoration(
          color: const Color(0xFF2C2C35),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Icon(icon, color: Colors.white, size: 50.sp),
      ),
    );
  }
}
