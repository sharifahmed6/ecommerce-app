import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../model/payment_model.dart';

class StoreSettingSetupPaymentsController extends GetxController {
  var payments = <PaymentModel>[].obs;
  var cashOnDelivery = true.obs;

  @override
  void onInit() {
    super.onInit();

    payments.value = [
      PaymentModel(
        id: 'paypal',
        name: 'Paypal',
        imagePath: 'assets/images/paypal.png',
      ),
      PaymentModel(
        id: 'wave',
        name: 'Wave Money',
        imagePath: 'assets/images/wave_money.png',
        requiresPhone: true,
      ),
      PaymentModel(
        id: 'paystack',
        name: 'Paystack',
        imagePath: 'assets/images/wavestack.png',
        connected: true,
      ),
      PaymentModel(
        id: 'stripe',
        name: 'Stripe',
        imagePath: 'assets/images/stripe.png',
      ),
    ];
  }

  /// Normal connect / disconnect
  void togglePayment(PaymentModel payment) {
    payment.connected = !payment.connected;
    payments.refresh();
  }

  /// Wave connect with phone
  void connectWave(PaymentModel payment, String phone) {
    payment.phone = phone;
    payment.connected = true;
    payments.refresh();
  }

  void disconnectWave(PaymentModel payment) {
    payment.phone = null;
    payment.connected = false;
    payments.refresh();
  }

  void toggleCashOnDelivery(bool value) {
    cashOnDelivery.value = value;
  }
}
