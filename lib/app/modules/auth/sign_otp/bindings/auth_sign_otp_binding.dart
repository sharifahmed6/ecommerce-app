import 'package:get/get.dart';

import '../controllers/auth_sign_otp_controller.dart';

class AuthSignOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthSignOtpController>(
      () => AuthSignOtpController(),
    );
  }
}
