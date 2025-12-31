import 'package:get/get.dart';
import 'package:mhd221_app/app/modules/analytics_screen/controllers/analytics_screen_controller.dart';
import 'package:mhd221_app/app/modules/home/controllers/home_controller.dart';
import 'package:mhd221_app/app/modules/order_screen/controllers/order_screen_controller.dart';
import 'package:mhd221_app/app/modules/product_screen/controllers/product_screen_controller.dart';
import 'package:mhd221_app/app/modules/product_screen/views/product_screen_view.dart';
import 'package:mhd221_app/app/modules/profile_screen/controllers/profile_screen_controller.dart';

import '../controllers/bottom_navbar_controller.dart';

class BottomNavbarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavbarController>(
      () => BottomNavbarController(),
    );
    Get.lazyPut<HomeController>(
      () => HomeController(),
      fenix: true,
    );
    Get.lazyPut<OrderScreenController>(
      () => OrderScreenController(),
      fenix: true,
    );
    Get.lazyPut<ProductScreenController>(
      () => ProductScreenController(),
      fenix: true,
    );
    Get.lazyPut<AnalyticsScreenController>(
      () => AnalyticsScreenController(),
      fenix: true,
    );
    Get.lazyPut<ProfileScreenController>(
      () => ProfileScreenController(),
      fenix: true,
    );
  }
}
