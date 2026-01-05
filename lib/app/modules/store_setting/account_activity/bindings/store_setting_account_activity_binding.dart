import 'package:get/get.dart';

import '../controllers/store_setting_account_activity_controller.dart';

class StoreSettingAccountActivityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingAccountActivityController>(
      () => StoreSettingAccountActivityController(),
    );
  }
}
