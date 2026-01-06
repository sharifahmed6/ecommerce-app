import 'package:get/get.dart';

import '../controllers/store_setting_app_language_controller.dart';

class StoreSettingAppLanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingAppLanguageController>(
      () => StoreSettingAppLanguageController(),
    );
  }
}
