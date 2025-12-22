import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../widget/onboarding_one.dart';
import '../widget/onboarding_two.dart';

class OnboardingScreenController extends GetxController {
  final PageController pageController = PageController();
 final currentPage = 0.obs;
 late final List<Widget> screenList = [
   OnboardingOne(pageController: pageController,),
   OnboardingTwo(),
 ];

}
