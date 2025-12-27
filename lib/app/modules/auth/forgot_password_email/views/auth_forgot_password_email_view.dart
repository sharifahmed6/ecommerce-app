import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../../../core/common/custom_button.dart';
import '../../../../core/common/custom_form_feild.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/auth_forgot_password_email_controller.dart';

class AuthForgotPasswordEmailView
    extends GetView<AuthForgotPasswordEmailController> {
  const AuthForgotPasswordEmailView({super.key});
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Image.asset('assets/images/forgot_password_image.png'),
              ),
              SizedBox(height: screenHeight * 0.06),
              RichText(
                text: TextSpan(
                  text: 'Confirm ',
                  style: GoogleFonts.poppins(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff1E1E1E),
                  ),
                  children: [
                    TextSpan(
                      text: 'Email Address',
                      style: GoogleFonts.poppins(
                        color: Color(0xff0052FF),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              TextTitleSmall(
                text: 'We have sent OTP to your email',
                color: Color(0xff636F85),
              ),
              SizedBox(height: screenHeight * 0.01),
              TextTitleSmall(
                text: 'example@gmail.com',
                color: Color(0xff1E1E1E),
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: screenHeight * 0.01),
              SizedBox(height: screenHeight * 0.01),
              SizedBox(height: screenHeight * 0.03),
              Align(
                alignment: Alignment.centerLeft,
                child: TextTitleSmall(text: 'Email'),
              ),
              SizedBox(height: screenHeight * 0.01),
              CustomFormFeild(
                text: 'Email Address',
                icon: Icons.email_outlined,
              ),
              SizedBox(height: screenHeight * 0.1),
              CustomButton(text: 'Verify OTP', onTap: () {
                Get.toNamed(Routes.AUTH_FORGOT_OTP_VERIFY); 
              }),
            ],
          ),
        ),
      ),
    );
  }
}
