import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthForgotOtpVerifyController extends GetxController {
  final pinController = TextEditingController();
  RxInt seconds = 60.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    seconds.value = 60;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void resendCode() {
    startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
