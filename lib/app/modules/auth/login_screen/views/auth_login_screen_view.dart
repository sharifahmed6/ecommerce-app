import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/app_colors.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';
import 'package:mhd221_app/app/core/common/image_url.dart';
import 'package:mhd221_app/app/core/common/text_title.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../controllers/auth_login_screen_controller.dart';

class AuthLoginScreenView extends GetView<AuthLoginScreenController> {
  const AuthLoginScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: FractionallySizedBox(
              alignment: Alignment.topCenter,
              heightFactor: 0.40,
              child: Container(
                color: const Color(0xff0052FF),
                child: Center(
                  child: SvgPicture.asset(ImageUrl.splashLogo, width: 170.w),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 40.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.r),
                  topRight: Radius.circular(30.r),
                ),
              ),
              child: Form(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextTitle(text: 'Get Back To Account'),
                      SizedBox(height: screenHeight * 0.02),
                      CustomFormFeild(
                        text: 'Email Address',
                        icon: Icons.email_outlined,
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      CustomFormFeild(
                        text: 'Passwprd',
                        imagePath: 'assets/images/password_Icon.png',
                      ),
                      SizedBox(height: screenHeight * 0.016),
                      GestureDetector(
                        onTap: () {
                          print('click');
                        },
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: TextTitleSmall(
                            text: 'Forgot Password?',
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                            color: Color(
                              0xff000000,
                            ).withAlpha((2.56 * 66).toInt()),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomButton(text: 'Login', onTap: () {}),
                      SizedBox(height: screenHeight * 0.02),
                      RichText(
                        text: TextSpan(
                          text: 'Are you a new member? ',
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            color: Color(
                              0xff000000,
                            ).withAlpha((2.56 * 66).toInt()),
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign Up',
                              style: GoogleFonts.poppins(
                                fontSize: 18.sp,
                                color: Color(0xff0052FF),
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                 Get.toNamed(Routes.AUTH_SIGNUP_SCREEN);
                                },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Color(
                                0xff000000,
                              ).withAlpha((2.56 * 15).toInt()),
                              thickness: 1,
                            ),
                          ),
                          SizedBox(width: screenHeight * 0.01),
                          TextTitleSmall(
                            text: 'Or Continue with',
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                            color: Color(
                              0xff000000,
                            ).withAlpha((2.56 * 66).toInt()),
                          ),
                          SizedBox(width: screenHeight * 0.01),
                          Expanded(
                            child: Divider(
                              color: Color(
                                0xff000000,
                              ).withAlpha((2.56 * 15).toInt()),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5.w,
                        children: [
                          Image.asset(
                            ImageUrl.googleLogo,
                            width: 40.w,
                            height: 40.h,
                          ),
                          Icon(Icons.apple, size: 50.sp),
                          Image.asset(
                            ImageUrl.facebookLogo,
                            width: 40.w,
                            height: 40.h,
                          ),
                        ],
                      ),
                    ],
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
