import 'package:get/get.dart';

import '../controllers/create_discount_screen_controller.dart';

class CreateDiscountScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateDiscountScreenController>(
      () => CreateDiscountScreenController(),
    );
  }
}
