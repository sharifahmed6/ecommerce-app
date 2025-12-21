import 'package:get/get.dart';

import '../controllers/auth_login_screen_controller.dart';

class AuthLoginScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthLoginScreenController>(
      () => AuthLoginScreenController(),
    );
  }
}
