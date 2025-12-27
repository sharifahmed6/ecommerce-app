import 'package:get/get.dart';

import '../controllers/auth_forgot_password_email_controller.dart';

class AuthForgotPasswordEmailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthForgotPasswordEmailController>(
      () => AuthForgotPasswordEmailController(),
    );
  }
}
