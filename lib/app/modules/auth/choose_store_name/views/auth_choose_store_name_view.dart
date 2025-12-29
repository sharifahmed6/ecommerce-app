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
                  Get.offNamed(Routes.BOTTOM_NAVBAR);
                },),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
