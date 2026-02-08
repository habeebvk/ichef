import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:ichef/utils/responsive.dart';

class JointTableDialog extends StatefulWidget {
  const JointTableDialog({super.key});

  @override
  State<JointTableDialog> createState() => _JointTableDialogState();
}

class _JointTableDialogState extends State<JointTableDialog> {
  final List<String> selectedTables = [];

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
                  "Joint tables",
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: Responsive.isMobile(context) ? 40.sp : 30.sp,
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
              "Joint table T7 With:",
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
                final isSelected = selectedTables.contains(tableNum);
                return InkWell(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedTables.remove(tableNum);
                      } else {
                        selectedTables.add(tableNum);
                      }
                    });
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
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: const Color(0xFF22334F).withOpacity(0.4),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: const Color(0xFF3B82F6).withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32.w,
                    height: 32.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFFBE8AFF).withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.priority_high_rounded,
                        color: const Color(0xFFBE8AFF),
                        size: 30.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      "Orders From Both Tables will be combined in to one bill",
                      style: GoogleFonts.montserrat(
                        color: const Color(0xFFBE8AFF).withOpacity(0.8),
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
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
                        borderRadius: BorderRadius.circular(16.r),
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
                      gradient: selectedTables.isNotEmpty
                          ? const LinearGradient(
                              colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            )
                          : null,
                      color: selectedTables.isEmpty
                          ? const Color(0xFF9EA3A9)
                          : null,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: TextButton(
                      onPressed: () {
                        // Logic for confirm join
                        Get.back();
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        padding: EdgeInsets.symmetric(vertical: 26.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        "Confirm Join",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize:Responsive.isMobile(context) ? 30.sp : 25.sp,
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
