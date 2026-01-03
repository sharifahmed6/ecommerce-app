import 'package:get/get.dart';

import '../controllers/auth_selected_country_controller.dart';

class AuthSelectedCountryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthSelectedCountryController>(
      () => AuthSelectedCountryController(),
    );
  }
}
