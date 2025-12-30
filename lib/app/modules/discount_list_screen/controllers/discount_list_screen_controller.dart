import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../model/discount_model.dart';

class DiscountListScreenController extends GetxController {
  RxList<DiscountModel> discounts = <DiscountModel>[
    DiscountModel(
      title: "Discount #01",
      date: "10/05/25 To 15/05/25",
      isActive: true,
    ),
    DiscountModel(
      title: "Discount #02",
      date: "10/05/25 To 15/05/25",
      isActive: true,
    ),
    DiscountModel(
      title: "Discount #03",
      date: "10/05/25 To 15/05/25",
      isActive: false,
    ),
  ].obs;

  RxBool tempStatus = true.obs;

  void openStatusSheet(int index) {
    tempStatus.value = discounts[index].isActive;

    Get.bottomSheet(
      Container(
        padding:  EdgeInsets.all(16.w),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => ListTile(
              title:  TextTitleSmall(text: 'Active',fontSize: 20,fontWeight: FontWeight.w600,),
              trailing: Radio<bool>(
                value: true,
                activeColor: Colors.blue,
                focusColor: Color(0xff0052FF),
                groupValue: tempStatus.value,
                onChanged: (v) => tempStatus.value = v!,
              ),
            )),
            Obx(() => ListTile(
              title:  TextTitleSmall(text: 'Inactive',fontSize: 20,fontWeight: FontWeight.w600,),
              trailing: Radio<bool>(
                value: false,
                groupValue: tempStatus.value,
                onChanged: (v) => tempStatus.value = v!,
              ),
            )),
             SizedBox(height: 10.h),
            CustomButton(text: 'Update')
          ],
        ),
      ),
    );
  }
}
