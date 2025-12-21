import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/auth_login_screen_controller.dart';

class AuthLoginScreenView extends GetView<AuthLoginScreenController> {
  const AuthLoginScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AuthLoginScreenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AuthLoginScreenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
