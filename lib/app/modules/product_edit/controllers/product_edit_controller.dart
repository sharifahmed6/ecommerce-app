import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/product_quantity_model.dart';

class ProductEditController extends GetxController {
  RxString quantityController = ''.obs;
  RxBool offerDiscount = false.obs;
  RxBool inStock = true.obs;
  // color selected start
  Rx<Color> selectedColor = Colors.white.obs;
  RxString hexValue = ''.obs;

  void updateColorFromHex(String hex) {
    if (hex.isEmpty) return;

    hex = hex.replaceAll('#', '').toUpperCase();

    if (hex.length == 6) {
      selectedColor.value = Color(int.parse('FF$hex', radix: 16));
      hexValue.value = '#$hex';
    }
  }

  /// Color → HEX (6 digit only)
  void updateHexFromColor(Color color) {
    final rgb = color.value.toRadixString(16).padLeft(8, '0').substring(2);
    hexValue.value = '#${rgb.toUpperCase()}';
  }
  // colors selectd end
  // Size Selected start
  RxString selectedSize = ''.obs;
  RxString availableProduct = ''.obs;
  /// card show / hide
  RxBool showVariantCard = false.obs;
  /// current editing index (optional)
  RxInt editingIndex = (-1).obs;
  /// FINAL DATA LIST
  RxList<VariantGroup> variants = <VariantGroup>[].obs;
  void tryAutoAddVariant(String sizeOffering) {
    if (hexValue.value.isNotEmpty &&
        selectedSize.value.isNotEmpty &&
        quantityController.value.isNotEmpty &&
        availableProduct.value.isNotEmpty) {
      addVariant(sizeOffering);
      showVariantCard.value = false;
    }
  }

  final List<String> sizeList = ['XS', 'S', 'M', 'L', 'XL',  'XXL'];
  final List<String> availableProductList = ['In Stock', 'Out of stock'];
  // Size Selected end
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
  String get hexColor =>
      '#${selectedColor.value.value.toRadixString(16).substring(2).toUpperCase()}';
  void addVariant(String sizeOffering) {
    final item = VariantItem(
      color: hexValue.value,
      size: selectedSize.value,
      quantity: int.tryParse(quantityController.value) ?? 0,
      inStock: availableProduct.value == 'In Stock',
    );

    final index =
    variants.indexWhere((v) => v.sizeOffering == sizeOffering);

    if (index == -1) {
      variants.add(
        VariantGroup(
          sizeOffering: sizeOffering,
          items: [item],
        ),
      );
    } else {
      variants[index].items.add(item);
    }

    clearVariantForm();
  }

  void clearVariantForm() {
    selectedColor.value = Colors.white;
    hexValue.value = '';
    selectedSize.value = '';
    quantityController.value = '';
    availableProduct.value = '';
  }

}
