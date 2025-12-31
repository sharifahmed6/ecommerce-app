import 'dart:io';
import 'dart:ui' as BorderType;

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/appearance_branding_controller.dart';

class AppearanceBrandingView extends GetView<AppearanceBrandingController> {
  const AppearanceBrandingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextTitleSmall(
          text: 'Appearance & Branding',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _title('Store Logo'),
              _uploadBox('Upload Store Logo'),
              SizedBox(height: 10.h),
              _uploadBox('Upload Favicon'),

              _title('Primary Color'),
              _colorRow('Primary Color', controller.primaryColor),

              _title('Secondary Color'),
              _colorRow('Secondary Color', controller.secondaryColor),

              _title('Font'),
              _dropdown(),

              _title('Store Banner'),
              _uploadBox('Upload Store Banner (Optional)'),

              _title('Layout Style'),
              _selectTile('Select Template'),
              SizedBox(height: 24.h),

              /// Update Button
              CustomButton(text: 'Update'),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------------- WIDGETS ----------------

  Widget _title(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 6.h),
      child: TextTitleSmall(
        text: text,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _uploadBox(String text) {
    return DottedBorder(
      options: RectDottedBorderOptions(
        dashPattern: [10, 5],
        strokeWidth: 2,
        padding: EdgeInsets.all(16),
        color: Color(0xffD1D6DB),
      ),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
        child: Column(
          children: [
            Image.asset('assets/images/imageUploadLogo.png'),
            SizedBox(height: 6.h),
            TextTitleSmall(
              text: text,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 2.h),
            TextTitleSmall(
              text: 'Supports: JPG, JPEG, PNG • Max 10MB',
              color: Color(0xff636F85),
              fontSize: 12,
            ),
            SizedBox(height: 8.h),
            Padding(
              padding: EdgeInsets.all(12.0.w),
              child: CustomButton(
                text: 'Choose file',
                backgroundColor: Colors.transparent,
                borderColor: Color(0xffD1D6DB),
                textColor: Color(0xff636F85),
                fontSize: 12.sp,
                radius: 100.r,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorRow(String label, Rx<Color> color) {
    return Obx(
      () => Container(
        height: 48.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: _inputBox(),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xff0052FF).withAlpha((2.56 * 20).toInt()),
              child: Image.asset('assets/images/colorAppearence.png'),
            ),
            SizedBox(width: 8.w),
            Text(label),
            const Spacer(),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Color(0xff0052FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.r),
                ),
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: const Text('Pick'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdown() {
    return Obx(
      () => Container(
        height: 48.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: _inputBox(),
        child: DropdownButton<String>(
          value: controller.selectedFont.value,
          isExpanded: true,
          underline: const SizedBox(),
          items: [
            'Inter',
            'Roboto',
            'Poppins',
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) => controller.selectedFont.value = v!,
        ),
      ),
    );
  }

  Widget _selectTile(String text) {
    return Container(
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: _inputBox(),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Color(0xff0052FF).withAlpha((2.56 * 20).toInt()),
              child: Image.asset('assets/images/layout_icon.png')
          ),
          SizedBox(width: 8.w),
          Text(text),
          const Spacer(),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }

  BoxDecoration _inputBox() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: const Color(0xffE5E7EB)),
    );
  }
}
