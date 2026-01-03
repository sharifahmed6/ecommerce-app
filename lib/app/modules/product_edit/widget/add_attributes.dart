import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/modules/product_edit/controllers/product_edit_controller.dart';

import '../../../core/common/text_title_small.dart';

class AddAttributes extends StatelessWidget {
   AddAttributes({super.key});
final controller = Get.put(ProductEditController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: Column(
        children: [
          SvgPicture.asset('assets/images/attrbuate.svg'),
        ]
      )
    );
  }
  Widget _productSizeBar() {
    return Column(
      children: [
        // ---------- Top Filter Tabs ----------
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(2, (index) {
            final texts = [
              'Size',
              'Color',
            ];
            return GestureDetector(
              onTap: () => controller.changeAttributes(index),
              child: Container(
                margin: EdgeInsets.only(right: 8.w),
                padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10),
                decoration: BoxDecoration(
                  color: controller.selectedAttributes.value == index
                      ? Colors.white
                      : Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: controller.selectedAttributes.value == index
                        ? const Color(0xff0052FF)
                        : const Color(0xffD1D6DB),
                  ),
                ),
                child: TextTitleSmall(
                  text: texts[index],
                  color: controller.selectedAttributes.value == index
                      ? Color(0xff0052FF)
                      : const Color(0xff1E1E1E),
                ),
              ),
            );
          }),
        )),
        SizedBox(height: 16.h),
        // ---------- CONTENT (IMPORTANT FIX) ----------
        Obx(() {
          if (controller.selectedAttributes.value == 0) {
            return Text('Small.....');
          } else if(controller.selectedAttributes.value == 1){
            return Text('Medium.....');
          }else if(controller.selectedAttributes.value == 2){
            return Text('Large.....');
          }else{
            return Text('Extra Large.....');
          }
        }),
      ],
    );
  }
}
