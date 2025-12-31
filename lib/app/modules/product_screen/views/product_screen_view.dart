import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../../order_screen/widget/all_product.dart';
import '../controllers/product_screen_controller.dart';
import '../widget/all_product.dart';

class ProductScreenView extends GetView<ProductScreenController> {
  const ProductScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(5.w),
        title: TextTitleSmall(text: 'Products',fontSize: 18,fontWeight: FontWeight.w600,),
        centerTitle: false,
        actions: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: Color(0xff0052FF),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
      body:Column(
        children: [
          // ---------- Top Filter Tabs ----------
          Obx(() => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: List.generate(4, (index) {
                final texts = [
                  'All',
                  'In Stock',
                  'Out of Stock',
                  'Drafts',
                ];

                return GestureDetector(
                  onTap: () => controller.changeIndex(index),
                  child: Container(
                    margin: EdgeInsets.only(right: 8.w),
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10),
                    decoration: BoxDecoration(
                      color: controller.selectedIndex.value == index
                          ? const Color(0xff0052FF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(
                        color: controller.selectedIndex.value == index
                            ? const Color(0xff0052FF)
                            : const Color(0xffD1D6DB),
                      ),
                    ),
                    child: TextTitleSmall(
                      text: texts[index],
                      color: controller.selectedIndex.value == index
                          ? Colors.white
                          : const Color(0xff1E1E1E),
                    ),
                  ),
                );
              }),
            ),
          )),

          SizedBox(height: 16.h),

          // ---------- CONTENT (IMPORTANT FIX) ----------
          Expanded(
            child: Obx(() {
              if (controller.selectedIndex.value == 0) {
                return AllProductList();
              } else if(controller.selectedIndex.value == 1){
                return Text('looading...');
              }else if(controller.selectedIndex.value == 2){
                return Text('looading...');
              }else if(controller.selectedIndex.value == 3){
                return Text('looading...');
              }else{
                return Text('looading...');
              }
            }),
          ),
        ],
      ),
    );
  }
}
