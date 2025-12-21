import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/auth_signup_screen_controller.dart';

class AuthSignupScreenView extends GetView<AuthSignupScreenController> {
  const AuthSignupScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AuthSignupScreenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AuthSignupScreenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
