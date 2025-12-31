import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../core/common/image_url.dart';
import '../../../core/common/text_title_small.dart';
import '../controllers/product_edit_controller.dart';

class ProductEditView extends GetView<ProductEditController> {
  const ProductEditView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Add Product'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _label('Product Title'),
            _input('Lorem Ipsum Pro'),

            _label('Description'),
            _input(
              'Lorem ipsum dolor sit amet consectetur.',
              maxLines: 3,
            ),

            _label('Price'),
            _input('50.99', keyboardType: TextInputType.number),

            /// Offer Discount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Offer Discount'),
                Obx(() => Switch(
                  value: controller.offerDiscount.value,
                  onChanged: controller.toggleDiscount,
                )),
              ],
            ),

            Obx(() => controller.offerDiscount.value
                ? _input('50', keyboardType: TextInputType.number)
                : const SizedBox()),

            SizedBox(height: 12.h),

            /// Size Offering
            _label('Size Offering'),
            Row(
              children: ['Small', 'Medium', 'Large'].map((e) {
                return Obx(() => Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: ChoiceChip(
                    label: Text(e),
                    selected: controller.selectedSizeOffer.value == e,
                    onSelected: (_) =>
                    controller.selectedSizeOffer.value = e,
                  ),
                ));
              }).toList(),
            ),

            SizedBox(height: 16.h),

            /// Color Options
            _label('Color Options'),
            Row(
              children: List.generate(6, (index) {
                return Obx(() => GestureDetector(
                  onTap: () => controller.selectedColor.value = index,
                  child: Container(
                    margin: EdgeInsets.only(right: 8.w),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: Colors.primaries[index],
                      borderRadius: BorderRadius.circular(4),
                      border: controller.selectedColor.value == index
                          ? Border.all(color: Colors.black, width: 2)
                          : null,
                    ),
                  ),
                ));
              }),
            ),

            SizedBox(height: 16.h),

            /// Size Chips
            _label('Size'),
            Wrap(
              spacing: 8,
              children: ['S', 'M', 'L', 'XL', 'XXL'].map((e) {
                return Obx(() => ChoiceChip(
                  label: Text(e),
                  selected: controller.selectedSizes.contains(e),
                  onSelected: (_) => controller.toggleSize(e),
                ));
              }).toList(),
            ),

            SizedBox(height: 16.h),

            /// Upload Images
            _label('Add Images'),
            _uploadBox(),

            SizedBox(height: 16.h),

            /// Category
            _label('Category'),
            GestureDetector(
              onTap: () => _openCategorySheet(context),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
                decoration: _borderBox(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => Text(
                      controller.category.value.isEmpty
                          ? 'Enter your Category'
                          : controller.category.value,
                      style: const TextStyle(color: Colors.grey),
                    )),
                    const Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12.h),

            _label('Quantity Available'),
            _input('30', keyboardType: TextInputType.number),

            /// Stock
            Row(
              children: [
                Obx(() => Switch(
                  value: controller.inStock.value,
                  onChanged: (v) => controller.inStock.value = v,
                )),
                Obx(() => Text(
                  controller.inStock.value ? 'In Stock' : 'Out of stock',
                )),
              ],
            ),

            SizedBox(height: 24.h),

            /// Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: const Text('Save Product'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- widgets ----------------

  Widget _label(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _input(String hint,
      {int maxLines = 1, TextInputType keyboardType = TextInputType.text}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: TextField(
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  Widget _uploadBox() {
    return DottedBorder(
      options: RectDottedBorderOptions(
        dashPattern: [10, 5],
        strokeWidth: 2,
        padding: EdgeInsets.all(16),
        color: Color(0xffD1D6DB),
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Column(
          children: [
            const Icon(Icons.image_outlined, size: 40),
            const SizedBox(height: 6),
            const Text('Upload Images'),
            const Text(
              'Supports: JPG, JPEG, PNG • Max 10MB',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Choose file'),
            )
          ],
        ),
      ),
    );
  }

  BoxDecoration _borderBox() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: const Color(0xffD1D5DB)),
    );
  }
  void _openCategorySheet(BuildContext context) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add Category',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  hintText: 'Category Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Category Description',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.setCategory(titleCtrl.text);
                    Get.back();
                  },
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

}
