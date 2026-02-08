import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ichef/src/product/controllers/product_controller.dart';
import 'package:ichef/src/product/views/order_summary_screen.dart';
import 'package:ichef/utils/colors.dart';
import 'package:ichef/utils/responsive.dart';
import 'package:ichef/gen/assets.gen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichef/src/product/widgets/joint_table_dialog.dart';
import 'package:ichef/src/product/widgets/change_table_dialog.dart';
import 'package:ichef/src/home/views/drawer_widget.dart';
import 'cart_screen.dart';

class ProductScreen extends GetView<ProductController> {
  const ProductScreen({super.key});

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
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: SafeArea(
            child: Responsive.isMobile(context)
                ? _buildMobileLayout(context)
                : _buildLargeLayout(context),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            _buildActionToolbar(context),
            _buildSearchAndFilters(context),
            Expanded(child: _buildMenuGrid(context)),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: _buildCartFooter(context),
        ),
      ],
    );
  }

  Widget _buildLargeLayout(BuildContext context) {
    return Column(
      children: [
        _buildHeader(context),
        _buildActionToolbar(context),
        SizedBox(height: 10),
        _buildSearchAndFilters(context, chipsOnly: true),
        SizedBox(height: 20),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildSearchAndFilters(context, searchOnly: true),
                    Expanded(child: _buildMenuGrid(context)),
                  ],
                ),
              ),
              const VerticalDivider(width: 1, color: Color(0x1AFFFFFF)),
              SizedBox(
                width: 400.w,
                child: const OrderSummaryWidget(showHeader: false),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilters(
    BuildContext context, {
    bool chipsOnly = false,
    bool searchOnly = false,
  }) {
    bool isLarge = !Responsive.isMobile(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: isLarge ? (searchOnly ? 0.h : 8.h) : 24.h,
        bottom: isLarge ? (chipsOnly ? 0.h : 12.h) : 24.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!searchOnly) ...[
            Row(
              children: [
                Text(
                  "Menu",
                  style: GoogleFonts.montserrat(
                    fontSize: Responsive.isMobile(context) ? 60.sp : 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (!Responsive.isMobile(context)) ...[
                  SizedBox(width: 24.w),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: _buildCategoryChips(),
                    ),
                  ),
                ],
              ],
            ),
            if (Responsive.isMobile(context)) ...[
              SizedBox(height: 16.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: _buildCategoryChips(),
              ),
            ],
          ],
          if (!chipsOnly) ...[
            if (!searchOnly) SizedBox(height: 30.h),
            _buildSearchBar(),
            SizedBox(height: 10.h),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Row(
        children: [
          Builder(
            builder: (context) => InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Icon(
                Icons.menu,
                color: const Color(0xFFE7E0EC),
                size: 60.sp,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          SvgPicture.asset(
            'assets/images/ichef_logo_new.svg',
            height: Responsive.isMobile(context) ? 60.h : 80.h,
          ),
          const Spacer(),
          if (Responsive.isMobile(context))
            InkWell(
              onTap: () => Get.to(() => const OrderSummaryScreen()),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 106.w,
                    height: 66.h,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                        size: 45.sp,
                      ),
                    ),
                  ),
                  Positioned(
                    top: -30.r,
                    right: -30.r,
                    child: Container(
                      padding: EdgeInsets.all(30.r),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Obx(
                        () => Text(
                          controller.cartCount.toString(),
                          style: GoogleFonts.montserrat(
                            color: const Color(0xFF9333EA),
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
        ],
      ),
    );
  }

  Widget _buildActionToolbar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        constraints: BoxConstraints(
          minHeight: Responsive.isMobile(context) ? 100.h : 80.h,
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: const Color(0xFF121212),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0x1AFFFFFF), width: 1.w),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_back_ios,
                color: const Color(0xFFE7E0EC),
                size: Responsive.isMobile(context) ? 40.sp : 30.sp,
              ),
            ),
            Obx(
              () => Expanded(
                child: InkWell(
                  onTap: () => controller.toggleDeliveryMode(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      controller.isDeliveryMode.value
                          ? Row(
                              children: [
                                Text(
                                  "Delivery",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: Responsive.isMobile(context)
                                        ? 50.sp
                                        : 30.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                SvgPicture.asset(
                                  'assets/images/delivery_icon.svg',
                                  width: Responsive.isMobile(context)
                                      ? 35.w
                                      : 24.w,
                                  height: Responsive.isMobile(context)
                                      ? 35.h
                                      : 24.h,
                                ),
                              ],
                            )
                          : Text(
                              controller.tableTitle.value,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: Responsive.isMobile(context)
                                    ? 50.sp
                                    : 30.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                      if (!Responsive.isMobile(context))
                        Text(
                          "Select items to add to order",
                          style: GoogleFonts.montserrat(
                            color: const Color(0xff9CA3AF),
                            fontSize: 12.sp,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            if (!Responsive.isMobile(context)) ...[
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const ChangeTableDialog(),
                  );
                },
                child: SvgPicture.asset(
                  'assets/images/change_table_btn.svg',
                  height: 48.h,
                ),
              ),
              SizedBox(width: 12.w),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const JointTableDialog(),
                  );
                },
                child: SvgPicture.asset(
                  'assets/images/joint_table_btn.svg',
                  height: 48.h,
                ),
              ),
            ] else ...[
              _buildToolbarIcon(
                context,
                Icons.swap_horiz,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const ChangeTableDialog(),
                  );
                },
              ),
              SizedBox(width: 12.w),
              _buildToolbarIcon(
                context,
                Icons.grid_view,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const JointTableDialog(),
                  );
                },
              ),
            ],
            SizedBox(width: 12.w),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbarIcon(
    BuildContext context,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: 180.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: const Color(0x1AFFFFFF), width: 1.w),
        ),
        child: Center(
          child: Icon(
            icon,
            color: Colors.white,
            size: Responsive.isMobile(context) ? 60.sp : 20.sp,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return Row(
      children: controller.categories.map((category) {
        return Padding(
          padding: EdgeInsets.only(right: 10.w),
          child: Obx(() {
            final isSelected = controller.selectedCategory.value == category;
            return InkWell(
              onTap: () => controller.selectedCategory.value = category,
              borderRadius: BorderRadius.circular(20.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                      : null,
                  color: isSelected ? null : Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.white.withOpacity(0.1),
                    width: 1.w,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: const Color(0xFF9333EA).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  category,
                  style: GoogleFonts.poppins(
                    color: isSelected
                        ? Colors.white
                        : Colors.white.withOpacity(0.6),
                    fontSize: Responsive.isMobile(Get.context!) ? 36.sp : 13.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }),
        );
      }).toList(),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 60.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Container(
        margin: EdgeInsets.all(1.2.w),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: TextField(
          onChanged: (value) => controller.searchText.value = value,
          textAlignVertical: TextAlignVertical.center,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontSize: Responsive.isMobile(Get.context!) ? 28.sp : 14.sp,
          ),
          decoration: InputDecoration(
            hintText: 'Search Item/code/shortcut',
            hintStyle: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.w200,
              fontSize: Responsive.isMobile(Get.context!) ? 40.sp : 14.sp,
            ),
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
            suffixIcon: Icon(
              Icons.search,
              color: Color(0xffD3D3D3),
              size: 50.sp,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    return Obx(
      () => GridView.builder(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 100.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isMobile ? 2 : 3,
          crossAxisSpacing: 20.w,
          mainAxisSpacing: 20.h,
          childAspectRatio: isMobile ? 0.68 : 0.78,
        ),
        itemCount: controller.filteredMenuItems.length,
        itemBuilder: (context, index) {
          final item = controller.filteredMenuItems[index];
          return _buildMenuCard(item);
        },
      ),
    );
  }

  Widget _buildMenuCard(Map<String, String> item) {
    return InkWell(
      onTap: () {
        controller.addToCart(item);
      },
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0x1AFFFFFF), width: 1.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(item['image']!, fit: BoxFit.cover),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.4),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 6.h),
                  Text(
                    item['name']!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: Responsive.isMobile(Get.context!)
                          ? 28.sp
                          : 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/images/currency_symbol.svg',
                        width: Responsive.isMobile(Get.context!) ? 40.w : 20.w,
                        height: Responsive.isMobile(Get.context!) ? 34.h : 17.h,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        item['price']!,
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF60A5FA),
                          fontSize: Responsive.isMobile(Get.context!)
                              ? 32.sp
                              : 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartFooter(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 0.h, 20.w, 24.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 56.h,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12.r),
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
                  onTap: () => Get.to(() => const CartScreen()),
                  borderRadius: BorderRadius.circular(12.r),
                  child: Center(
                    child: Obx(
                      () => Text(
                        'Go to Cart (${controller.cartCount.toString()})',
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: Responsive.isMobile(context)
                              ? 32.sp
                              : 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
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
}
