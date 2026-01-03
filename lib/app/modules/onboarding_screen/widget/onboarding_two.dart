import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../../core/common/app_colors.dart';

class OnboardingTwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// Background image
          Positioned(
            child: Image.asset(
              'assets/images/onboarding_screen_two.jpg',
              width: double.infinity,
              height: screenHeight * 0.7,
              fit: BoxFit.cover,
            ),
          ),

          Align (
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff000000),
                        ),
                        children: [
                          TextSpan(
                            text: 'Get paid ',
                            style: GoogleFonts.poppins(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff000000),
                            ),
                          ),
                          WidgetSpan(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Text('securely',style: GoogleFonts.poppins(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),),
                              )
                          ),
                          TextSpan(
                            text: ' with Wave, PayPal or Paystack',
                            style: GoogleFonts.poppins(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff000000),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Lorem ipsum dolor sit amet conse ctetur. Senectus sed vitae enim.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        color: Color(0xff000000).withAlpha(146),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.1),
                    CustomButton(text: 'Get Started',onTap: (){
                      Get.toNamed(Routes.AUTH_GMAIL_SELECTED_SCREEN);
                    },)
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}