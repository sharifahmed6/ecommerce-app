import 'package:get/get.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration(seconds: 3), () {
       Get.offNamed(Routes.ONBOARDING_SCREEN);
    });
  }
}
