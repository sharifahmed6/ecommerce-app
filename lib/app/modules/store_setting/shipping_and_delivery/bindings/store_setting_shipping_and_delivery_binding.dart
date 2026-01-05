import 'package:get/get.dart';

import '../controllers/store_setting_shipping_and_delivery_controller.dart';

class StoreSettingShippingAndDeliveryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingShippingAndDeliveryController>(
      () => StoreSettingShippingAndDeliveryController(),
    );
  }
}
