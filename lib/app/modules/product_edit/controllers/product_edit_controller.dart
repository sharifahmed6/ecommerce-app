import 'package:get/get.dart';

class ProductEditController extends GetxController {
  RxBool offerDiscount = false.obs;
  RxBool inStock = true.obs;
final selectedIndex = (-1).obs;
final selectedAttributes = 0.obs;

  RxString category = ''.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
  void changeAttributes(int index) {
    selectedAttributes.value = index;
  }
  void toggleDiscount(bool v) {
    offerDiscount.value = v;
  }


  void setCategory(String value) {
    category.value = value;
  }
}
