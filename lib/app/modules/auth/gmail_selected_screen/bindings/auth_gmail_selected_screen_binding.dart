import 'package:get/get.dart';

import '../controllers/auth_gmail_selected_screen_controller.dart';

class AuthGmailSelectedScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthGmailSelectedScreenController>(
      () => AuthGmailSelectedScreenController(),
    );
  }
}
