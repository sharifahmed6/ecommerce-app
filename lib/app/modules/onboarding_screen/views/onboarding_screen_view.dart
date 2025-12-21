import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/onboarding_screen_controller.dart';

class OnboardingScreenView extends GetView<OnboardingScreenController> {
   OnboardingScreenView({super.key});
  final PageController pageController = PageController();
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView.builder(
            itemCount: controller.screenList.length,
              controller: pageController,
              onPageChanged: (index){
                controller.currentPage.value = index;
              },
              itemBuilder:(context, index){
                return controller.screenList[index];
              }
          ),
        ],
      ),
    );
  }
}
