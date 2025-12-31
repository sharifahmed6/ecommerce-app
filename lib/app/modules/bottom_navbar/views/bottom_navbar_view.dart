import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/app_colors.dart';
import 'package:mhd221_app/app/modules/analytics_screen/views/analytics_screen_view.dart';
import 'package:mhd221_app/app/modules/order_screen/views/order_screen_view.dart';
import 'package:mhd221_app/app/modules/product_screen/views/product_screen_view.dart';
import 'package:mhd221_app/app/modules/profile_screen/views/profile_screen_view.dart';

import '../../all_popular_product/views/all_popular_product_view.dart';
import '../../home/views/home_view.dart';
import '../controllers/bottom_navbar_controller.dart';

class BottomNavbarView extends GetView<BottomNavbarController> {
   BottomNavbarView({super.key});
  final List<Widget> screens = const [
    HomeView(),
    OrderScreenView(),
    ProductScreenView(),
    AnalyticsScreenView(),
    ProfileScreenView()
  ];

  final List<String> icons = [
    "assets/images/home_icon.svg",
    "assets/images/order.svg",
    "assets/images/order_icon.svg",
    "assets/images/payment_icon.svg",
    "assets/images/profile.svg",
  ];
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Obx(()=> screens[controller.selectedIndex.value]),
      /*  bottomNavigationBar: Padding(
          padding: EdgeInsets.all(14.w),
          child: Container(
            height: screenHeight * 0.1,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(35.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(70),
                  blurRadius: 50,
                  offset: const Offset(10, 10),
                ),
              ],
            ),
            child: Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(icons.length, (index) {
                  final isActive =
                      controller.selectedIndex.value == index;

                  return GestureDetector(
                    onTap: () => controller.changeIndex(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 48.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: isActive
                            ? Color(0xff3375FF)
                            : Colors.transparent,
                        boxShadow: [
                          BoxShadow(
                            color: isActive
                                ? Colors.white
                                : Colors.transparent,
                            blurRadius: 0,
                            offset: const Offset(1, -1),
                          ),
                          BoxShadow(
                            color: isActive
                                ? Colors.white
                                : Colors.transparent,
                            blurRadius: 0,
                            offset: const Offset(-1, 1),
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(
                        icons[index],
                        height: 100.h,
                        fit: BoxFit.contain,
                        colorFilter: ColorFilter.mode(
                           Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),*/
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(14.w),
          child: Container(
            height: screenHeight * 0.1,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(35.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(70),
                  blurRadius: 50,
                  offset: const Offset(10, 10),
                ),
              ],
            ),
            child: Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(icons.length, (index) {
                  final isActive =
                      controller.selectedIndex.value == index;

                  return GestureDetector(
                    onTap: () => controller.changeIndex(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary
                            : Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(12.w),
                        child: SvgPicture.asset(
                          icons[index],
                          colorFilter: ColorFilter.mode(
                            isActive ? Colors.white : Color(0xff727677),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        )
    );
  }
}
