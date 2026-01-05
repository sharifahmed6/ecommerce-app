import 'package:get/get.dart';

class StoreSettingShippingAndDeliveryController extends GetxController {
final offerDelivery = true.obs;
final picupStatus = true.obs;
void offerDeliveryChange(bool value) {
offerDelivery.value = value;
}
void picupStatusChange(bool value) {
picupStatus.value = value;
}

}
