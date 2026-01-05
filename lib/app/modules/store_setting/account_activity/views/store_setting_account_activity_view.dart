import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_account_activity_controller.dart';

class StoreSettingAccountActivityView
    extends GetView<StoreSettingAccountActivityController> {
  const StoreSettingAccountActivityView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset(ImageUrl.backButton),
        ),
        title: TextTitleSmall(
          text: "Account Activity",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset('assets/images/account_activity.png'),
            SizedBox(height: 20.h,),
            Expanded(
              child: ListView.separated(
                  itemBuilder: (context, index){
                    return Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(10.r),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                            blurRadius: 10,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextTitleSmall(
                                  text: "Iphone 13 Pro Max",
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xff0052FF),
                                ),
                                SizedBox(height: 4.h),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on_outlined, size: 14),
                                    SizedBox(width: 4.w),
                                    Expanded(
                                      child: TextTitleSmall(
                                        text: "Lahore, Pakistan",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 2.h),
                                TextTitleSmall(
                                  text: "192.674.5.4",
                                  fontSize: 12,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: CustomButton(
                              text: 'Log Out',
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index){
                    return SizedBox(height: 10.h,);
                  },
                  itemCount: 5
              ),
            )
          ],
        ),
      ),
    );
  }
}
