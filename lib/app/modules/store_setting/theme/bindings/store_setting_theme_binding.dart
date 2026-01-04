import 'package:get/get.dart';

import '../controllers/store_setting_theme_controller.dart';

class StoreSettingThemeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingThemeController>(
      () => StoreSettingThemeController(),
    );
  }
}
