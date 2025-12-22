import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/app_colors.dart';

import '../controllers/onboarding_screen_controller.dart';

class OnboardingScreenView extends GetView<OnboardingScreenController> {
   OnboardingScreenView({super.key});
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: controller.screenList.length,
              controller: controller.pageController,
              onPageChanged: (index){
                controller.currentPage.value = index;
              },
              itemBuilder:(context, index){
                return controller.screenList[index];
              }
          ),
          Positioned(
            bottom: 110.h,
            child: buildDots(),
          ),
        ],
      ),
    );
  }
   Widget buildDots() {
     return Obx(
           () => Row(
         mainAxisAlignment: MainAxisAlignment.center,
         children: List.generate(controller.screenList.length, (index) {
           return AnimatedContainer(
             duration: const Duration(milliseconds: 300),
             margin: const EdgeInsets.symmetric(horizontal: 5),
             height: 8.h,
             width:  40.w,
             decoration: BoxDecoration(
               color: controller.currentPage.value == index
                   ? AppColors.primary
                   : Color(0xff0052FF).withAlpha(143),
               borderRadius: BorderRadius.circular(20.r),
             ),
           );
         }),
       ),
     );
   }
}
