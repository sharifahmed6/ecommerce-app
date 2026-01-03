import 'package:currency_picker/currency_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../../../core/common/text_title_small.dart';
import '../controllers/auth_selected_currency_controller.dart';

class AuthSelectedCurrencyView extends GetView<AuthSelectedCurrencyController> {
  const AuthSelectedCurrencyView({super.key});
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
        title: TextTitleSmall(text: 'Select Currency',fontSize: 18,fontWeight: FontWeight.w600,),
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: Column(
          children: [
            Obx(() {
              return InkWell(
                onTap: () {
                  showCurrencyPicker(
                    context: context,
                    showFlag: true,
                    showCurrencyName: true,
                    showCurrencyCode: true,
                    onSelect: (currency) {
                      controller.selectedCurrency.value = currency.code;
                      controller.selectedSymbol.value = currency.symbol;
                      print('${currency.code} and ${currency.symbol}');
                    },
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    controller.selectedCurrency.value.isEmpty
                        ? 'Select Currency'
                        : '${controller.selectedCurrency.value} (${controller.selectedSymbol.value})',
                  ),
                ),
              );
            })
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: CustomButton(text: 'Complete Setup',
        onTap: () {
          Get.toNamed(Routes.AUTH_SIGN_OTP);
        },
        ),
      ),
    );
  }
}
