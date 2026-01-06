import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/wallet_controller.dart';

class WalletView extends GetView<WalletController> {
  const WalletView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(5.w),
        title: TextTitleSmall(
          text: 'Wallet',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _balenceCard(),
              SizedBox(height: 16.h),
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: Color(0xff0052FF).withAlpha((2.56 * 40).toInt()),
                    width: 1.w,
                  ),
                ),
                child: Column(
                  children: [
                    TextTitleSmall(
                      text: '💡 Need More Tokens?',
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    TextTitleSmall(
                      text: 'Recharge your wallet on the web',
                      fontWeight: FontWeight.w500,
                      color: Color(0xff636F85),
                    ),
                    SizedBox(height: 10.h),
                    CustomButton(
                      text: 'Open portal.mashop.app',
                      textColor: Color(0xffFFFFFF),
                      image: Image.asset('assets/images/portal.png'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              TextTitleSmall(
                text: 'Transaction History',
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 16.h),
              ListView.separated(
                shrinkWrap:  true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: [
                        BoxShadow(
                          color: Color(
                            0xff000000,
                          ).withAlpha((2.56 * 10).toInt()),
                          blurRadius: 10.r,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Row(
                      spacing: 16.w,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: Color(0xffDCFCE7),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Image.asset(
                            'assets/images/welcome_bonus.png',
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextTitleSmall(
                                text: 'Welcome Bonus',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: 10.h,),
                              Row(
                                spacing: 4.w,
                                children: [
                                  Icon(
                                    Icons.watch_later_outlined,
                                    color: Color(0xff64748B),
                                    size: 18.sp,
                                  ),
                                  TextTitleSmall(
                                    text: '16m ago',
                                    fontSize: 12,
                                    color: Color(0xff64748B),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        TextTitleSmall(
                          text: '+25',
                          color: Color(0xff34A853),
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (_, __) {
                  return SizedBox(height: 16.h);
                },
                itemCount: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container _balenceCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(
          colors: [Color(0xff9512F9), Color(0xff0052FF)],
          begin: Alignment.topLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 6.w,
            children: [
              Image.asset('assets/images/current_balence_icon.png'),
              TextTitleSmall(
                text: 'Current Balance',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xffFFFFFF),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          TextTitleSmall(
            text: '18.5',
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xffFFFFFF),
          ),
          SizedBox(height: 10.h),
          TextTitleSmall(
            text: 'Tokens (≈ 1,850 FCFA)',
            color: Color(0xffFFFFFF),
          ),
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.all(1.w),
            decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.circular(10.r),
              gradient: LinearGradient(
                colors: [Color(0xff9562FF), Color(0xff6733D3)],
                begin: Alignment.topLeft,
                end: Alignment.topRight,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextTitleSmall(
                text: 'Tokens (≈ 1,850 FCFA)',
                fontWeight: FontWeight.w500,
                color: Color(0xffFFFFFF),
              ),
              TextTitleSmall(
                text: '-5 Tokens',
                fontWeight: FontWeight.w500,
                color: Color(0xffFFFFFF),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
