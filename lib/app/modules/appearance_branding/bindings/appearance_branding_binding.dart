import 'package:get/get.dart';

import '../controllers/appearance_branding_controller.dart';

class AppearanceBrandingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppearanceBrandingController>(
      () => AppearanceBrandingController(),
    );
  }
}
