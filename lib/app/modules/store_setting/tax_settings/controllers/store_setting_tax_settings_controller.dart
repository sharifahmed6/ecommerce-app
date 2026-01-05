import 'package:get/get.dart';

class StoreSettingTaxSettingsController extends GetxController {
 final applyText = true.obs;
 final selectedCategory = "".obs;
 final selectedTax = false.obs;
 final taxMethod = "".obs;
void changeSelectedTax(bool value){
  selectedTax.value = value;
}
  void changeApplyText(bool value) {
   applyText.value = value;
 }
 final menuList = [
   "Fashion & Clothing",
   "Food & Beverages",
   "Electronics",
   "Beauty & Cosmetics",
   "Home & Living",
   "Sports & Fitness",
   "Books & Media",
   "Other",
 ];

}
