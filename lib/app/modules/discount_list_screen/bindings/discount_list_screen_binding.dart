import 'package:get/get.dart';

import '../controllers/discount_list_screen_controller.dart';

class DiscountListScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DiscountListScreenController>(
      () => DiscountListScreenController(),
    );
  }
}
