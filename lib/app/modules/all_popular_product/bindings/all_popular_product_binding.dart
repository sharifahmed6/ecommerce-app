import 'package:get/get.dart';

import '../controllers/all_popular_product_controller.dart';

class AllPopularProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllPopularProductController>(
      () => AllPopularProductController(),
    );
  }
}
