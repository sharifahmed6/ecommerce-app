import 'package:get/get.dart';

class StoreSettingTaxSettingsController extends GetxController {
 final applyText = true.obs;
  void changeApplyText(bool value) {
   applyText.value = value;
 }
}
