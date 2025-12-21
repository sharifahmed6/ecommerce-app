import 'package:get/get.dart';

import '../controllers/auth_choose_store_name_controller.dart';

class AuthChooseStoreNameBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthChooseStoreNameController>(
      () => AuthChooseStoreNameController(),
    );
  }
}
