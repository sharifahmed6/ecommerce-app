import 'package:get/get.dart';

import '../controllers/store_setting_whatsapp_contact_controller.dart';

class StoreSettingWhatsappContactBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingWhatsappContactController>(
      () => StoreSettingWhatsappContactController(),
    );
  }
}
