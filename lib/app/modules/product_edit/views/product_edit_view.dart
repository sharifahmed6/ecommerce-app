import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';
import 'package:mhd221_app/app/modules/product_edit/widget/add_attributes.dart';

import '../../../core/common/custom_button.dart';
import '../../../core/common/image_url.dart';
import '../../../core/common/text_title_small.dart';
import '../../../routes/app_pages.dart';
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
            CustomFormFeild(text: 'Enter your Product Title'),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextTitleSmall(
                  text: 'Description',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                GestureDetector(
                  onTap: () {
                    showSuccessDialog(context);
                  },
                  child: Row(
                    spacing: 4.w,
                    children: [
                      SvgPicture.asset('assets/images/ai_generate.svg'),
                      TextTitleSmall(
                        text: 'Generate with Al (0.5 Token)',
                        fontSize: 12,
                        color: Color(0xff0052FF),
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            CustomFormFeild(
              text: 'Lorem ipsum dolor sit amet consectetur.',
              maxLine: 3,
            ),
            SizedBox(height: 8.h),
            TextTitleSmall(
              text:
                  '💡 Manual description is FREE. AI generation costs 0.5 Token.',
              color: Color(0xff636F85),
              fontSize: 12,
            ),
            SizedBox(height: 12.h),
            _label('Price'),
            SizedBox(height: 12.h),
            CustomFormFeild(text: '50.99'),

            /// Offer Discount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Offer Discount'),
                Obx(
                  () => Switch(
                    activeThumbColor: Colors.white,
                    activeTrackColor: Color(0xff0052FF),
                    inactiveTrackColor: Colors.grey,
                    inactiveThumbColor: Colors.white,
                    value: controller.offerDiscount.value,
                    onChanged: controller.toggleDiscount,
                  ),
                ),
              ],
            ),
            Obx(
              () => controller.offerDiscount.value
                  ? CustomFormFeild(text: '50')
                  : const SizedBox(),
            ),
            SizedBox(height: 12.h),
            /// Size Offering
            _productSizeBar(context),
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
                    Obx(
                      () => Text(
                        controller.category.value.isEmpty
                            ? 'Enter your Category'
                            : controller.category.value,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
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
                Obx(
                  () => Switch(
                    inactiveTrackColor: Color(0xff94A3B8),
                    inactiveThumbColor: Colors.white,
                    activeTrackColor: Color(0xff0052FF),
                    activeThumbColor: Colors.white,
                    value: controller.inStock.value,
                    onChanged: (v) => controller.inStock.value = v,
                  ),
                ),
                 Text(
                   'In Stock',
                  ),
                SizedBox(width: 20.w,),
                Obx(
                      () => Switch(
                        inactiveTrackColor: Color(0xff94A3B8),
                       inactiveThumbColor: Colors.white,
                    activeTrackColor: Color(0xff0052FF),
                    activeThumbColor: Colors.white,
                    value: controller.inStock.value,
                    onChanged: (v) => controller.inStock.value = v,
                  ),
                ),
                Text(
                  'Out of stock',
                ),
              ],
            ),

            SizedBox(height: 24.h),

            /// Save Button
            CustomButton(
                text: 'Save Product',
              radius: 10,
            ),
          ],
        ),
      ),
    );
  }

  Widget _productSizeBar(context) {
    return Column(
      children: [
        // ---------- Top Filter Tabs ----------
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(3, (index) {
              final texts = ['Small', 'Medium', 'Large'];

              return GestureDetector(
                onTap: () {
                  controller.changeIndex(index);
                  // showSmallDialog(context);
                },
                child: Container(
                  margin: EdgeInsets.only(right: 8.w),
                  padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10),
                  decoration: BoxDecoration(
                    color: controller.selectedIndex.value == index
                        ? Colors.white
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: controller.selectedIndex.value == index
                          ? const Color(0xff0052FF)
                          : const Color(0xffD1D6DB),
                    ),
                  ),
                  child: TextTitleSmall(
                    text: texts[index],
                    color: controller.selectedIndex.value == index
                        ? Color(0xff0052FF)
                        : const Color(0xff1E1E1E),
                  ),
                ),
              );
            }),
          ),
        ),
        SizedBox(height: 16.h),
        // ---------- CONTENT (IMPORTANT FIX) ----------
        Obx(() {
          if (controller.selectedIndex.value == 0) {
            return Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Color(0xffF3F4F6),
                border: BoxBorder.all(color: Color(0xffD1D6DB)),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                      boxShadow: [
                        BoxShadow(
                          color: Color(
                            0xff000000,
                          ).withAlpha((2.56 * 5).toInt()),
                          blurRadius: 5,
                          spreadRadius: 0,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Obx((){
                      if(!controller.showVariantCard.value){
                        return SizedBox.shrink();
                      }
                      return Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 3.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(
                                    0xff0052FF,
                                  ).withAlpha((2.56 * 10).toInt()),
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                                child: TextTitleSmall(
                                  text: 'SMALL',
                                  color: Color(0xff0052FF),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              TextTitleSmall(
                                text:
                                '${controller.quantityController.value == '' ? '0' : controller.quantityController.value} Items',
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: () {},
                                child: CircleAvatar(
                                  backgroundColor: Colors.transparent,
                                  child: SvgPicture.asset(
                                    'assets/images/delete_icon.svg',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextTitleSmall(
                                      text: 'Color',
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(height: 6.h),
                                    Obx(() {
                                      return GestureDetector(
                                        onTap: () => _openColorPicker(context),
                                        child: Container(
                                          height: 45,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 24,
                                                height: 24,
                                                decoration: BoxDecoration(
                                                  color:
                                                  controller
                                                      .selectedColor
                                                      .value ==
                                                      ''
                                                      ? null
                                                      : controller
                                                      .selectedColor
                                                      .value,
                                                  borderRadius:
                                                  BorderRadius.circular(4),
                                                  border: Border.all(
                                                    color: Colors.grey.shade400,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                controller.hexValue.value == ''
                                                    ? 'Select'
                                                    : controller.hexValue.value,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextTitleSmall(
                                      text: 'Size',
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(height: 6.h),
                                    Obx(() {
                                      return DropdownButtonFormField<String>(
                                        initialValue:
                                        controller.selectedSize.value == ''
                                            ? null
                                            : controller.selectedSize.value,
                                        hint: Text('Select'),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_outlined,
                                        ),
                                        items: controller.sizeList
                                            .map(
                                              (size) => DropdownMenuItem(
                                            value: size,
                                            child: Text(size),
                                          ),
                                        )
                                            .toList(),
                                        onChanged: (value) {
                                          controller.selectedSize.value = value!;
                                          controller.tryAutoAddVariant('SMALL');
                                        },
                                        decoration: InputDecoration(
                                          contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 12,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextTitleSmall(
                                      text: 'Quantity',
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(height: 6.h),
                                    TextField(
                                      decoration: InputDecoration(hintText: '0'),
                                      onChanged: (value) {
                                        controller.quantityController.value = value;
                                        controller.tryAutoAddVariant('SMALL');
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextTitleSmall(
                                      text: 'Available Product',
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(height: 6.h),
                                    Obx(() {
                                      return DropdownButtonFormField<String>(
                                        initialValue:
                                        controller.availableProduct.value ==
                                            ''
                                            ? null
                                            : controller.availableProduct.value,
                                        hint: Text('Select'),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_outlined,
                                        ),
                                        items: controller.availableProductList
                                            .map(
                                              (size) => DropdownMenuItem(
                                            value: size,
                                            child: Text(size),
                                          ),
                                        )
                                            .toList(),
                                        onChanged: (value) {
                                          controller.availableProduct.value = value!;
                                          controller.tryAutoAddVariant('SMALL');
                                        },
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: 2.w,
                                            vertical: 12.h,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ),
                  SizedBox(height: 16.w),
                  CustomButton(
                    text: 'Add variant to small',
                    icon: Icons.add,
                    onTap: () {
                      controller.showVariantCard.value = true;
                      controller.clearVariantForm();
                    },
                  ),
                ],
              ),
            );
          } else if (controller.selectedIndex.value == 1) {
            return Text('Medium.....');
          } else if (controller.selectedIndex.value == 2) {
            return Text('Large.....');
          } else {
            return Text('Extra Large.....');
          }
        }),
      ],
    );
  }

  // ---------------- widgets ----------------

  Widget _label(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  Widget _input(
    String hint, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: TextField(
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
            OutlinedButton(onPressed: () {}, child: const Text('Choose file')),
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

  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min, // important
              children: [
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: SvgPicture.asset(
                    'assets/images/ai_generate.svg',
                    width: 30.w,
                    height: 30.h,
                  ),
                ),
                SizedBox(height: 16.h),
                TextTitleSmall(
                  text: 'Generate AI Description?',
                  fontSize: 18,
                  color: Color(0xff1E1E1E),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 8.h),
                TextTitleSmall(
                  text:
                      'AI will create an engaging product description based on the product name.',
                  color: Color(0xff636F85),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                Container(
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: Color(0xff0052FF).withAlpha((2.56 * 40).toInt()),
                    ),
                  ),
                  child: Row(
                    spacing: 8.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        color: Color(0xff0052FF),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextTitleSmall(
                            text: 'Cost: 0.5 Token',
                            color: Color(0xff003CB9),
                          ),
                          TextTitleSmall(
                            text: 'Your balance: 20 Tokens',
                            color: Color(0xff003CB9),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly, // important
                  spacing: 8.w,
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'Cancel',
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ),
                    Expanded(
                      child: CustomButton(
                        text: 'Generate',
                        onTap: () {
                          // your generate logic
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showSmallDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) {
        return AddAttributes();
      },
    );
  }

  void _openColorPicker(BuildContext context) {
    Color tempColor = controller.selectedColor.value;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Pick a color"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ColorPicker(
                  pickerColor: controller.selectedColor.value,
                  onColorChanged: (color) {
                    tempColor = color;
                    controller.updateHexFromColor(color);
                    controller.tryAutoAddVariant('SMALL');
                  },
                  enableAlpha: false,
                  showLabel: false,
                ),

                SizedBox(height: 12.h),
                TextTitleSmall(text: 'HEX Color'),
                SizedBox(height: 8.h),

                /// HEX input
                Obx(() {
                  return TextField(
                    decoration: const InputDecoration(
                      prefixText: "#",
                      border: OutlineInputBorder(),
                    ),
                    controller: TextEditingController(
                      text: controller.hexValue.value.replaceAll('#', ''),
                    ),
                    onChanged: controller.updateColorFromHex,
                  );
                }),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.selectedColor.value = tempColor;
                Get.back();
              },
              child: const Text("Done"),
            ),
          ],
        );
      },
    );
  }
}
