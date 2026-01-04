import 'package:get/get.dart';

import '../controllers/store_setting_screen_controller.dart';

class StoreSettingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingScreenController>(
      () => StoreSettingScreenController(),
    );
  }
}
