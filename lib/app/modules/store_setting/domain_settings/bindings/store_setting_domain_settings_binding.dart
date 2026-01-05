import 'package:get/get.dart';

import '../controllers/store_setting_domain_settings_controller.dart';

class StoreSettingDomainSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingDomainSettingsController>(
      () => StoreSettingDomainSettingsController(),
    );
  }
}
