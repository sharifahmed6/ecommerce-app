import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/modules/product_screen/controllers/product_screen_controller.dart';
import 'package:mhd221_app/app/modules/product_screen/widget/product_status_sheet.dart';

class AllProductList extends StatelessWidget {
   AllProductList({super.key});
final controller = Get.find<ProductScreenController>();
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.62,
      ),
      itemCount: controller.products.length,
      itemBuilder: (context, index) {
        final product = controller.products[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                blurRadius: 10,
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12.r),
                      ),
                      child: Image.asset(
                        product['image'],
                        height: 140.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  /// Edit icon
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                          ),
                          isScrollControlled: true,
                          builder: (_) => const ProductStatusSheetDesign(),
                        );

                      },
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset('assets/images/product_edit_icon.svg'),
                      ),
                    ),
                  ),

                  /// Sold out overlay
                  if (product['status'] == 'out_of_stock')
                    Positioned.fill(
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Color(0xff000000).withAlpha((2.56 * 60).toInt()),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(12.r),
                          ),
                        ),
                        child: TextTitleSmall(text: 'SOLDOUT', color: Colors.white,fontSize: 12,fontWeight: FontWeight.w600,),
                      ),
                    ),
                ],
              ),

              Padding(
                padding: EdgeInsets.all(8.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                  TextTitleSmall(text: product['title'],fontWeight: FontWeight.w600,),
                    SizedBox(height: 4.h),
                    /// Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.orange, size: 14.sp),
                            SizedBox(width: 4.w),
                            TextTitleSmall(text: "${product['rating']}(${product['reviews']})",),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "\$${product['price']}",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );

  }

}
