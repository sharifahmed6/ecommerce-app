import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/common/custom_button.dart';
import '../../../../core/common/custom_form_feild.dart';
import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title.dart';
import '../../../../core/common/text_title_small.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/auth_signup_screen_controller.dart';

class AuthSignupScreenView extends GetView<AuthSignupScreenController> {
  const AuthSignupScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: FractionallySizedBox(
              alignment: Alignment.topCenter,
              heightFactor: 0.35,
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
              padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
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
                      TextTitle(text: 'Create Account'),
                      SizedBox(height: screenHeight * 0.02),
                      CustomFormFeild(
                        text: 'Email Address',
                        icon: Icons.email_outlined,
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomFormFeild(
                        text: 'Phone Number',
                        icon: Icons.phone_android_outlined,
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomFormFeild(
                        text: 'Country',
                        imagePath: 'assets/images/country.png',
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomFormFeild(
                        text: 'Password',
                        imagePath: 'assets/images/password_Icon.png',
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomFormFeild(
                        text: 'Confirm Password',
                        imagePath: 'assets/images/password_Icon.png',
                      ),
                      SizedBox(height: screenHeight * 0.016),
                      Row(
                        children: [
                          Checkbox(
                              value: false,
                              onChanged: (value){},
                            focusColor: Color(0xff000000).withAlpha((2.56 * 27).toInt()),
                            activeColor: Color(0xff000000).withAlpha((2.56 * 27).toInt()),
                          ),
                          Expanded(
                            child: RichText(
                                text: TextSpan(
                                  text: 'I agree with ',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff000000).withAlpha((2.56 * 66).toInt())
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'Terms & Conditions',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xff000000).withAlpha((2.56 * 66).toInt()),
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                         // Get.toNamed(Routes.AUTH_TERMS_CONDITION_SCREEN);
                                        }
                                    ),
                                    TextSpan(
                                      text: ' and ',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff000000).withAlpha((2.56 * 66).toInt()),
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.underline,
                                        color: Color(0xff000000).withAlpha((2.56 * 66).toInt()),
                                      )
                                    )
                                  ]
                                )
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      CustomButton(text: 'Register', onTap: () {}),
                      SizedBox(height: screenHeight * 0.02),
                      RichText(
                        text: TextSpan(
                          text: 'Already a member? ',
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            color: Color(
                              0xff000000,
                            ).withAlpha((2.56 * 66).toInt()),
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(
                              text: 'Login',
                              style: GoogleFonts.poppins(
                                fontSize: 18.sp,
                                color: Color(0xff0052FF),
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                   Get.toNamed(Routes.AUTH_LOGIN_SCREEN);
                                },
                            ),
                          ],
                        ),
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
