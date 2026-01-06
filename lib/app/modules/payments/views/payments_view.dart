import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/payments_controller.dart';

class PaymentsView extends GetView<PaymentsController> {
  const PaymentsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(5.w),
        title: TextTitleSmall(text: 'Payments',fontSize: 18,fontWeight: FontWeight.w600,),
        centerTitle: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                  color: Color(0xff0052FF),
                  borderRadius: BorderRadius.circular(16.r)
              ),
              child: Row(
                spacing: 25.w,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextTitleSmall(
                          text: 'Total Earnings',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffFFFFFF),
                        ),
                        SizedBox(height: 5.h),
                        TextTitleSmall(
                          text: '\$560.90',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Color(0xffFFFFFF),
                        ),
                        SizedBox(height: 15.h),
                        CustomButton(text: 'Manage Payments',backgroundColor: Colors.white,textColor: Color(0xff0052FF),fontSize: 12,),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF).withAlpha((2.56 * 10).toInt()),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Image.asset('assets/images/payment_manage_Icon.png'),
                  )
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Recent Transactions',
              style: GoogleFonts.inter(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Color(0xff1E1E1E),
                decoration: TextDecoration.underline,
                decorationColor: Color(0xff1E1E1E),
              ),

            ),
            SizedBox(height: 16.h),
            Expanded(
              child: ListView.separated(
                  itemBuilder: (context,index){
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 16.h),
                      decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                            blurRadius: 10,
                            offset: Offset(0, 0),
                          )
                        ]
                      ),
                      child: Row(
                        spacing: 16.w,
                        children: [
                          Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: Color(0xff0052FF),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Image.asset('assets/images/transation.png'),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextTitleSmall(
                                text: 'Trans ID. 13493',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              Row(
                                spacing: 5.w,
                                children: [
                                  Icon(Icons.calendar_month, size: 16.w,),
                                  TextTitleSmall(
                                    text: '30/04/2025 | 05:10 PM',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                TextTitleSmall(
                                  text: '\$890.90',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff0052FF),
                                ),
                                TextTitleSmall(text: 'Paypal',color: Color(0xff636F85),fontSize: 12,)
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_,__){
                    return SizedBox(height: 12.h);
                  },
                  itemCount: 15
              ),
            )
          ],
        ),
      ),
    );
  }
}
