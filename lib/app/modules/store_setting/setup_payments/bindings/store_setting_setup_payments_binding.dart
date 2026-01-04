import 'package:get/get.dart';

import '../controllers/store_setting_setup_payments_controller.dart';

class StoreSettingSetupPaymentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingSetupPaymentsController>(
      () => StoreSettingSetupPaymentsController(),
    );
  }
}
