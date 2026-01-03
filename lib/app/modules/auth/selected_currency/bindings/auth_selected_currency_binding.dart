import 'package:get/get.dart';

import '../controllers/auth_selected_currency_controller.dart';

class AuthSelectedCurrencyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthSelectedCurrencyController>(
      () => AuthSelectedCurrencyController(),
    );
  }
}
