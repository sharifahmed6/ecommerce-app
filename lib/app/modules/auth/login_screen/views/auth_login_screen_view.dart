import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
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
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: TextTitle(text: 'Get Back To Account')),
                      SizedBox(height: screenHeight * 0.02),
                      TextTitleSmall(text: 'Email'),
                      SizedBox(height: screenHeight * 0.01),
                      CustomFormFeild(
                        text: 'Email Address',
                        icon: Icons.email_outlined,
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      TextTitleSmall(text: 'Password'),
                      SizedBox(height: screenHeight * 0.01),
                      CustomFormFeild(
                        text: 'Password',
                        imagePath: 'assets/images/password_Icon.png',
                      ),
                      SizedBox(height: screenHeight * 0.016),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Obx(
                            () => Row(
                              children: [
                                Checkbox(
                                  value: controller.isChecked.value,
                                  onChanged: (value) {
                                    controller.isChecked.value = value!;
                                  },
                                  focusColor: Color(0xff0052FF),
                                  activeColor: Colors.white,
                                  checkColor: Colors.black,
                                  fillColor: WidgetStateProperty.all(
                                    Colors.white,
                                  ),
                                  side: BorderSide(color: Color(0xff0052FF)),
                                ),
                                TextTitleSmall(
                                  text: 'Remember Me',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: Color(0xff0052FF),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(Routes.AUTH_FORGOT_PASSWORD_EMAIL);
                            },
                            child: TextTitleSmall(
                              text: 'Forgot Password?',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color(0xffFF4D4F),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomButton(text: 'Login', onTap: () {
                        showSuccessDialog(context);
                      }),
                      SizedBox(height: screenHeight * 0.02),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: 'Are you a new member? ',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              color: Color(0xff080A12),
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text: 'Sign Up',
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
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
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Color(0xffD1D6DB),
                              thickness: 1,
                            ),
                          ),
                          SizedBox(width: screenHeight * 0.01),
                          TextTitleSmall(
                            text: 'Or Continue with',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color(
                              0xff1E1E1E,
                            ).withAlpha((2.56 * 66).toInt()),
                          ),
                          SizedBox(width: screenHeight * 0.01),
                          Expanded(
                            child: Divider(
                              color: Color(0xffD1D6DB),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      _socialMediaIcon(),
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

  Widget _socialMediaIcon() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 5.w,
      children: [
        Container(
          padding: EdgeInsets.all(12.sp),
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            border: Border.all(color: Color(0xffD1D6DB)),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Image.asset(ImageUrl.googleLogo, width: 25.w),
        ),
        Container(
          padding: EdgeInsets.all(12.sp),
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            border: Border.all(color: Color(0xffD1D6DB)),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Image.asset(ImageUrl.facebookLogo, width: 25.w),
        ),
        Container(
          padding: EdgeInsets.all(12.sp),
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            border: Border.all(color: Color(0xffD1D6DB)),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(Icons.apple, size: 25.sp),
        ),
      ],
    );
  }
  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) {
        Future.delayed(const Duration(seconds: 3), () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }
          Get.offAllNamed(Routes.BOTTOM_NAVBAR);
        });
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
                        text: 'Congratulations!',
                        fontSize: 20,
                        color: Color(0xff1E1E1E),
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 8.h),
                      TextTitleSmall(
                        text: 'You have successfully Sign In .',
                        color: Color(0xff6C635B),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16.h),
                      SpinKitCircle(
                        color: Color(0xff0052FF),
                        size: 50.0,
                      )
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
