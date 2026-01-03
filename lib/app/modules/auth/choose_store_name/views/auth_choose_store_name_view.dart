import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../controllers/auth_choose_store_name_controller.dart';

class AuthChooseStoreNameView extends GetView<AuthChooseStoreNameController> {
  const AuthChooseStoreNameView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: SvgPicture.asset('assets/images/login_Screen.svg')),
                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      text: 'Setup Your ',
                      style: GoogleFonts.poppins(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff1E1E1E),
                      ),
                      children: [
                        TextSpan(
                          text: 'Store',
                          style: GoogleFonts.poppins(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff0052FF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Align(
                  alignment: Alignment.center,
                  child: TextTitleSmall(
                    text: 'Give your store a unique name & link.',
                    color: Color(0xff636F85),
                  ),
                ),
                SizedBox(height: 16.h),
                TextTitleSmall(
                  text: 'Store Name',
                  color: Color(0xff1E1E1E),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8.h),
                CustomFormFeild(
                    text: 'Enter your Store Name',
                ),
                SizedBox(height: 16.h),
                TextTitleSmall(
                  text: 'Store Link',
                  color: Color(0xff1E1E1E),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8.h),
                CustomFormFeild(
                  text: 'Enter your Store Link',
                ),
                SizedBox(height: 16.h),
                TextTitleSmall(
                  text: 'Select Your business category',
                  color: Color(0xff1E1E1E),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8.h),
                DropdownButtonFormField<String>(
                  hint: Text('Select your business category'),
                    dropdownColor: Colors.white,
                    style: GoogleFonts.poppins(
                      color: Color(0xff636F85),
                    ),
                    items: controller.menuList.map((country){
                      return DropdownMenuItem<String>(
                        value: country,
                        child: TextTitleSmall(text:country,fontSize: 16,fontWeight: FontWeight.w500,),
                      );
                    }).toList(),
                    onChanged: (value){
                      controller.selectedCategory.value = value ?? '';
                      print('$value');
                    },
                ),
                TextTitleSmall(
                  text: 'City',
                  color: Color(0xff1E1E1E),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8.h),
                CustomFormFeild(
                  text: 'e.g New York',
                ),
                SizedBox(height: screenHeight * 0.12),
                CustomButton(text: 'Save',onTap: (){
                  showSuccessDialog(context);
                },),
              ],
            ),
          ),
        ),
      ),
    );
  }
  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) {
        return Stack(
          children: [
            // 🔥 Background Blur
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: Colors.black.withOpacity(0), // must be transparent
              ),
            ),

            // Dialog UI
            Center(
              child: AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                content: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/success_alert_image.png',
                        height: 100.h,
                        width: 100.w,
                      ),
                      SizedBox(height: 16.h),
                      TextTitleSmall(
                        text: 'Create Your Store',
                        fontSize: 20,
                        color: Color(0xff1E1E1E),
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 8.h),
                      TextTitleSmall(
                        text: 'Waiting a moment...',
                        color: Color(0xff636F85),
                        textAlign: TextAlign.center,
                      ),
                      TextTitleSmall(
                        text: 'Al-powered setup with smart recommendations',
                        color: Color(0xff636F85),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16.h),
                      CustomButton(text: 'Let\'s Start!',onTap: (){
                        Get.offAllNamed(Routes.BOTTOM_NAVBAR);
                      },),
                      SizedBox(height: 16.h),
                      Container(
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: Color(0xffF3F4F6),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: TextTitleSmall(
                          text: '💎 Cost: 5 Tokens | Your balance: 25 Tokens',
                          fontSize: 14.sp,
                          color: Color(0xff1E1E1E),
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
