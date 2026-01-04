import 'package:get/get.dart';

class StoreSettingWhatsappContactController extends GetxController {
  final whatsAppMessage = true.obs;
  void whatsAppMessageEnabled(bool value) {
    whatsAppMessage.value = value;
  }
}
