import 'package:get/get.dart';

import '../controllers/store_setting_change_password_controller.dart';

class StoreSettingChangePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingChangePasswordController>(
      () => StoreSettingChangePasswordController(),
    );
  }
}
