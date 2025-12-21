import 'package:get/get.dart';

import '../controllers/auth_signup_screen_controller.dart';

class AuthSignupScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthSignupScreenController>(
      () => AuthSignupScreenController(),
    );
  }
}
