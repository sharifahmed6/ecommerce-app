import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/app_colors.dart';
import 'package:mhd221_app/app/core/common/image_url.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: SvgPicture.asset(
              'assets/images/splash_background.svg',
              width: 165.w,
              height: 150.h,
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 25.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xff000000).withAlpha((2.56 * 22).toInt()),
                        blurRadius: 46,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/images/Vector.png',
                    width: 80.w,
                    height: 50.h,
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Transform.translate(
                  offset: Offset(0, -8.h),
                  child: SvgPicture.asset(
                    ImageUrl.splashTextLogo,
                    fit: BoxFit.contain,
                  ),
                ),
                TextTitleSmall(text: 'BY EDEVERSE',fontSize: 18,color: Color(0xffFFFFFF),)
              ],
            ),
          ),
          Positioned(
            bottom: 40.h,
            left: 0,
            right: 0,
            child: Center(
              child:SpinKitCircle(
                color: Colors.white,
                size: 50.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
