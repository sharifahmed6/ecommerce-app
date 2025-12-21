import 'package:get/get.dart';

import '../controllers/auth_forgot_otp_verify_controller.dart';

class AuthForgotOtpVerifyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthForgotOtpVerifyController>(
      () => AuthForgotOtpVerifyController(),
    );
  }
}
