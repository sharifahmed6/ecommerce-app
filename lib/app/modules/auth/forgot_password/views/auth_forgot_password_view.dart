import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../../../core/common/custom_button.dart';
import '../../../../core/common/custom_form_feild.dart';
import '../../../../core/common/text_title.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/auth_forgot_password_controller.dart';

class AuthForgotPasswordView extends GetView<AuthForgotPasswordController> {
  const AuthForgotPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: TextTitle(text: 'Create New Password')),
              SizedBox(height: screenHeight * 0.02),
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
              )),
              SizedBox(height: screenHeight * 0.02),
              TextTitleSmall(text: 'Your password must include at least one symbol and be8 or more characters long.',fontSize: 12,color: Color(0xff6C635B),),
              SizedBox(height: screenHeight * 0.4),
              CustomButton(text: 'Save', onTap: () {
                showSuccessDialog(context);
              }
              ),
            ],
          ),
        ),
      ),
    );
  }
  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.2), // dark overlay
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
                  borderRadius: BorderRadius.circular(16),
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
                        text: 'You have successfully Create Password',
                        color: Color(0xff6C635B),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        width: 150.w,
                        child: CustomButton(
                          text: 'Go to Home',
                          onTap: () {
                            Get.offAllNamed(Routes.AUTH_LOGIN_SCREEN);
                          },
                        ),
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
