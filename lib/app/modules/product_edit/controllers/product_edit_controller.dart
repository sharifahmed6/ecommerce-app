import 'package:get/get.dart';

class ProductEditController extends GetxController {
  RxBool offerDiscount = false.obs;
  RxBool inStock = true.obs;

  RxString selectedSizeOffer = 'Small'.obs;
  RxList<String> selectedSizes = <String>[].obs;
  RxInt selectedColor = 0.obs;

  RxString category = ''.obs;

  void toggleDiscount(bool v) {
    offerDiscount.value = v;
  }

  void toggleSize(String size) {
    if (selectedSizes.contains(size)) {
      selectedSizes.remove(size);
    } else {
      selectedSizes.add(size);
    }
  }

  void setCategory(String value) {
    category.value = value;
  }
}
