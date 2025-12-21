import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/auth_gmail_selected_screen_controller.dart';

class AuthGmailSelectedScreenView
    extends GetView<AuthGmailSelectedScreenController> {
  const AuthGmailSelectedScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AuthGmailSelectedScreenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AuthGmailSelectedScreenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
