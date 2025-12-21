import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../widget/onboarding_one.dart';
import '../widget/onboarding_two.dart';

class OnboardingScreenController extends GetxController {
 final currentPage = 0.obs;
 final List<Widget> screenList = [
   OnboardingOne(),
   OnboardingTwo(),
 ];

}
