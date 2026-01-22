import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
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
              heightFactor: 0.25,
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
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 25.h),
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
                      TextTitleSmall(text: 'Phone Number'),
                      SizedBox(height: screenHeight * 0.01),
                      CustomFormFeild(
                        text: 'Phone Number',
                        icon: Icons.email_outlined,
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      TextTitleSmall(text: 'Password'),
                      SizedBox(height: screenHeight * 0.01),
                     Obx(()=>  CustomFormFeild(
                       obsecureIcon: controller.passwordObSecureText.value
                           ? Icons.visibility_off
                           : Icons.visibility,
                       obscureText: controller.passwordObSecureText.value,
                       text: 'Enter your password',
                       imagePath: 'assets/images/password_Icon.png',
                       onChange: (){
                         controller.passwordObSecureText.value = !controller.passwordObSecureText.value;
                       },
                       maxLine: 1,
                     )),
                      SizedBox(height: screenHeight * 0.01),
                      TextTitleSmall(text: 'Confirm Password'),
                      SizedBox(height: screenHeight * 0.01),
                      Obx(()=>  CustomFormFeild(
                        obsecureIcon: controller.confirmPasswordObSecureText.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        obscureText: controller.confirmPasswordObSecureText.value,
                        text: 'Enter your Confirm Password',
                        imagePath: 'assets/images/password_Icon.png',
                        onChange: (){
                          controller.confirmPasswordObSecureText.value = !controller.confirmPasswordObSecureText.value;
                        },
                        maxLine: 1,
                      )),
                      SizedBox(height: screenHeight * 0.016),
                      Obx(()=> Row(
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
                      )),
                      SizedBox(height: screenHeight * 0.02),
                      CustomButton(text: 'Register', onTap: () {
                        Get.toNamed(Routes.AUTH_SELECTED_COUNTRY);
                      }),
                      SizedBox(height: screenHeight * 0.02),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: 'Already a member? ',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              color: Color(0xff080A12),
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text: 'Login',
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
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
