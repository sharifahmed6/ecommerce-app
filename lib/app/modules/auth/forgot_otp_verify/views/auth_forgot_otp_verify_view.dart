import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/auth_forgot_otp_verify_controller.dart';

class AuthForgotOtpVerifyView extends GetView<AuthForgotOtpVerifyController> {
  const AuthForgotOtpVerifyView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AuthForgotOtpVerifyView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AuthForgotOtpVerifyView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
