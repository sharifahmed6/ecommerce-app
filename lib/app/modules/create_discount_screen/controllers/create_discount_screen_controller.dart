import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateDiscountScreenController extends GetxController {
  final titleCtrl = TextEditingController();
  final codeCtrl = TextEditingController();
  final valueCtrl = TextEditingController();
  final minValueCtrl = TextEditingController();
  RxString startDate = ''.obs;
  RxString endDate = ''.obs;
  RxString discountType = 'percentage'.obs;
  RxString applyTo = 'entire'.obs;
  RxString minimumType = 'amount'.obs;
  RxString usageLimit = 'total'.obs;
  Future<void> pickStartDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      startDate.value =
      "${picked.day}-${picked.month}-${picked.year}";
    }
  }

  Future<void> pickEndDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      endDate.value =
      "${picked.day}-${picked.month}-${picked.year}";
    }
  }
}
