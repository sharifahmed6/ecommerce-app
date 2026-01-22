import 'package:get/get.dart';

class VariantItem {
  final String color;
  final String size;
  final int quantity;
  final bool inStock;

  VariantItem({
    required this.color,
    required this.size,
    required this.quantity,
    required this.inStock,
  });
}

class VariantGroup {
  final String sizeOffering;
  RxList<VariantItem> items;

  VariantGroup({
    required this.sizeOffering,
    required List<VariantItem> items,
  }) : items = items.obs;
}
