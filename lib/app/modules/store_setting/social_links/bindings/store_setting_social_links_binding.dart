import 'package:get/get.dart';

import '../controllers/store_setting_social_links_controller.dart';

class StoreSettingSocialLinksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreSettingSocialLinksController>(
      () => StoreSettingSocialLinksController(),
    );
  }
}
