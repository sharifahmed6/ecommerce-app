import 'package:get/get.dart';

import '../controllers/store_setting_tax_settings_controller.dart';

class StoreSettingTaxSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingTaxSettingsController>(
      () => StoreSettingTaxSettingsController(),
    );
  }
}
