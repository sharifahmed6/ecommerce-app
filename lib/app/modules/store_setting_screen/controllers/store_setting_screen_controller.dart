import 'package:get/get.dart';

class StoreSettingScreenController extends GetxController {
  /// Two Factor Auth
  RxBool isTwoFactorEnabled = true.obs;

  void toggleTwoFactor(bool value) {
    isTwoFactorEnabled.value = value;
  }

  void onOptionTap(String title) {
    // Navigation / logic handle
    Get.snackbar('Tapped', title);

    // Example:
    // if (title == 'Edit Profile') {
    //   Get.to(() => EditProfileScreen());
    // }
  }
}
