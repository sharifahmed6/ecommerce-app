import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/image_url.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../../../routes/app_pages.dart';

class ProductStatusSheetDesign extends StatelessWidget {
  const ProductStatusSheetDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16.w,
        16.h,
        16.w,
        MediaQuery.of(context).viewInsets.bottom + 16.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Back
          Row(
            children: [
              Image.asset(ImageUrl.backButton),
              SizedBox(width: 8.w),
              Text('Back', style: TextStyle(fontSize: 14.sp)),
            ],
          ),

          SizedBox(height: 16.h),

          /// In Stock (selected)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextTitleSmall(text: 'In Stock',fontSize: 20,fontWeight: FontWeight.w600,),
              Icon(Icons.radio_button_checked, color: const Color(0xff0052FF)),
            ],
          ),

          SizedBox(height: 12.h),

          /// Out of Stock
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextTitleSmall(text: 'Out of Stock',fontSize: 20,fontWeight: FontWeight.w600,),
              Icon(Icons.radio_button_unchecked, color: Colors.grey),
            ],
          ),

          SizedBox(height: 16.h),
          Divider(),

          /// Edit button
          CustomButton(
            text: 'Edit',
            backgroundColor: Color(0xffF9FAFB),
            borderColor: Color(0xffD1D6DB),
            textColor: Color(0xff1E1E1E),
            onTap: () {
              Get.toNamed(Routes.PRODUCT_EDIT);
            },
          ),

          SizedBox(height: 12.h),

          /// Update button
          CustomButton(
            text: 'Update',
          ),

        ],
      ),
    );
  }
}
