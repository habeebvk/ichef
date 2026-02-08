import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ichef/utils/responsive.dart';

class CustomerDetailsDialog extends StatefulWidget {
  const CustomerDetailsDialog({super.key});

  @override
  State<CustomerDetailsDialog> createState() => _CustomerDetailsDialogState();
}

class _CustomerDetailsDialogState extends State<CustomerDetailsDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
    _addressController.addListener(_validateForm);
    _notesController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _validateForm() {
    // Check if any text is entered as per user request "when we write in textfields"
    // Or closer to "save details" enabling usually implies required fields are filled.
    // The previous design marked Phone and Address as required (*).
    // Let's assume validation requires Phone && Address to be non-empty at least?
    // Or user said "when we write in textfields". Let's check if the form has any content or if required fields are present.
    // I'll go with: if user inputs data into the required fields (Phone, Address).

    // Actually, looking at the image provided in the new request, "Phone Number" and "Delivery Address" have red asterisks.
    // I will require them to be non-empty.

    final isValid =
        _phoneController.text.isNotEmpty && _addressController.text.isNotEmpty;

    if (isValid != _isFormValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1E2530),
      insetPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Container(
        width: Get.width,
        height: Get.height,
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Customer Details",
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: Responsive.isMobile(context) ? 50.sp : 40.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "Fill the Details",
                      style: GoogleFonts.montserrat(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.close,
                    color: Colors.white.withOpacity(0.6),
                    size: 60.sp,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Expanded(
              // Wrap in Expanded/SingleChildScrollView for mobile full screen safety
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildTextField(
                      context,
                      "Customer Name",
                      "Enter Customer Name",
                      controller: _nameController,
                    ),
                    SizedBox(height: 16.h),
                    _buildTextField(
                      context,
                      "Phone Number",
                      "Enter Phone Number",
                      controller: _phoneController,
                    ),
                    SizedBox(height: 16.h),
                    _buildTextField(
                      context,
                      "Delivery Address",
                      "Enter Delivery Address",
                      maxLines: 3,
                      controller: _addressController,
                    ),
                    SizedBox(height: 16.h),
                    _buildTextField(
                      context,
                      "Delivery Notes",
                      "Eg: Ring Door bell , Gate Code,",
                      controller: _notesController,
                    ),
                  ],
                ),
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
                      padding: EdgeInsets.symmetric(vertical: 25.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: Responsive.isMobile(context) ? 40.sp : 30.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: _isFormValid
                          ? const LinearGradient(
                              colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            )
                          : null,
                      color: _isFormValid ? null : const Color(0xFFA0A0A0),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: TextButton(
                      onPressed: () {
                        if (_isFormValid) {
                          // Logic to save details
                          Get.back();
                        }
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        padding: EdgeInsets.symmetric(vertical:  26.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        "Save Details",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: Responsive.isMobile(context) ? 40.sp : 30.sp,
                          fontWeight: FontWeight.w500,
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

  Widget _buildTextField(
    BuildContext context,
    String label,
    String hint, {
    bool isRequired = false,
    int maxLines = 1,
    TextEditingController? controller
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: isRequired ? "* " : "",
            style: GoogleFonts.montserrat(
              color: Colors.red,
              fontSize: 40.sp,
              fontWeight: FontWeight.w400,
            ),
            children: [
              TextSpan(
                text: label,
                style: GoogleFonts.montserrat(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: Responsive.isMobile(context) ?  40.sp : 20.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF2A3441).withOpacity(0.5),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            style: GoogleFonts.montserrat(color: Colors.white, fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.montserrat(
                color: Colors.white.withOpacity(0.5),
                fontSize: Responsive.isMobile(context) ? 30.sp : 20.sp,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: maxLines > 1 ? 25.h : 15.h,
              ),
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }
}
