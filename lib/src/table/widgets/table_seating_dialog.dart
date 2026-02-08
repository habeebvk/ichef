import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class TableSeatingDialog extends StatelessWidget {
  const TableSeatingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        child: Container(
          width: 800.w,
          height: 600.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Top Row Seats
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSeat("B"),
                  SizedBox(width: 24.w),
                  _buildSeat("C"),
                  SizedBox(width: 24.w),
                  _buildSeat("D"),
                ],
              ),
              SizedBox(height: 24.h),

              // Middle Row (A, Table, E)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSeat("A"),
                  SizedBox(width: 24.w),
                  Container(
                    width: 324.w, // Approximate width of 3 seats + gaps
                    height: 100.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: Text(
                        "Table",
                        style: GoogleFonts.montserrat(
                          color: const Color(0xFF9CA3AF),
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 24.w),
                  _buildSeat("E"),
                ],
              ),
              SizedBox(height: 24.h),

              // Bottom Row Seats
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSeat("F"),
                  SizedBox(width: 24.w),
                  _buildSeat("G"),
                  SizedBox(width: 24.w),
                  _buildSeat("H"),
                ],
              ),
              SizedBox(height: 48.h),

              // Close Button
              SizedBox(
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    backgroundColor: const Color(0xFFEF4444), // Red
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Close",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(Icons.close, color: Colors.white, size: 16.sp),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeat(String label) {
    return Container(
      width: 100.w,
      height: 100.h,
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontSize: 24.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
