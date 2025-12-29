import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/text_title.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';
import 'package:pinput/pinput.dart';
import '../controllers/auth_sign_otp_controller.dart';

class AuthSignOtpView extends GetView<AuthSignOtpController> {
  const AuthSignOtpView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final defaultPinTheme = PinTheme(
      margin: EdgeInsets.symmetric(vertical: 0,horizontal: 5.w),
      width: 50.w,
      height: 45.h,
      textStyle: TextStyle(
        fontSize: 20,
        color: Color(0xff0052FF),
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffD1D6DB)), // initial border color
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue), // border blue
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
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
              Center(child: Image.asset('assets/images/signpu_otp_screen.png')),
              SizedBox(height: screenHeight * 0.02),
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
              Pinput(
                length: 4,
                controller: controller.pinController,
                keyboardType: TextInputType.number,
                defaultPinTheme: defaultPinTheme,
                submittedPinTheme: submittedPinTheme,
              ),
              SizedBox(height: screenHeight * 0.03),
              Obx(() {
                return controller.seconds.value > 0
                    ? Text(
                  "Resend Code (00:${controller.seconds.value.toString().padLeft(2, '0')})",
                  style: GoogleFonts.poppins(
                      color: Color(0xff1E1E1E),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500
                  ),
                )
                    : TextButton(
                  onPressed: () {
                    controller.resendCode();
                  },
                  child: Text("Resend Code",style: GoogleFonts.poppins(
                      color: Color(0xff1E1E1E),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500
                  ),),
                );
              }),
              SizedBox(height: screenHeight * 0.1),
              CustomButton(text: 'Verify OTP',onTap: (){
                Get.offAllNamed(Routes.AUTH_CHOOSE_STORE_NAME);
              },)
            ],
          ),
        ),
      ),
    );
  }
}
