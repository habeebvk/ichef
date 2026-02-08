import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:ichef/src/product/widgets/customer_details_dialog.dart';
import 'package:ichef/utils/responsive.dart';

class ChangeTableDialog extends StatefulWidget {
  const ChangeTableDialog({super.key});

  @override
  State<ChangeTableDialog> createState() => _ChangeTableDialogState();
}

class _ChangeTableDialogState extends State<ChangeTableDialog> {
  String? selectedTable;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1E2530),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      child: Container(
        width: Responsive.isMobile(context) ? 420.w : 600.w,
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Change Table",
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize:Responsive.isMobile(context) ? 40.sp : 30.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.close,
                    color: Colors.white.withOpacity(0.6),
                    size: 40.sp,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              "Move order from Table T7 To:",
              style: GoogleFonts.montserrat(
                color: Colors.white.withOpacity(0.5),
                fontSize:Responsive.isMobile(context) ? 30.sp : 20.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 24.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.1,
              ),
              itemCount: 20,
              itemBuilder: (context, index) {
                final tableNum = "T${index + 1}";
                final isSelected = selectedTable == tableNum;
                return InkWell(
                  onTap: () {
                    if (tableNum == "T2") {
                      Get.back(); // Close logic for change table first? Or overlay?
                      // User request: "when T2 in Tables is selected... this screen should appear"
                      // Usually replacing the dialog.
                      Get.back();
                      showDialog(
                        context: context,
                        builder: (context) => const CustomerDetailsDialog(),
                      );
                    } else {
                      setState(() {
                        selectedTable = tableNum;
                      });
                    }
                  },
                  borderRadius: BorderRadius.circular(10.r),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF6366F1)
                          : const Color(0xFF2A3441),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        tableNum,
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 32.h),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Get.back(),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFF2A3441),
                      padding: EdgeInsets.symmetric(vertical: 26.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize:Responsive.isMobile(context) ? 30.sp : 25.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: selectedTable != null
                          ? const LinearGradient(
                              colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            )
                          : null,
                      color: selectedTable == null
                          ? const Color(0xFF9EA3A9)
                          : null,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: TextButton(
                      onPressed: () {
                        // Logic for confirm change
                        Get.back();
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        padding: EdgeInsets.symmetric(vertical:Responsive.isMobile(context) ? 16.h :26.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        "Confirm Change",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: Responsive.isMobile(context) ? 30.sp : 25.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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
}
