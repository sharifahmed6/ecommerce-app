import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/auth_choose_store_name_controller.dart';

class AuthChooseStoreNameView extends GetView<AuthChooseStoreNameController> {
  const AuthChooseStoreNameView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AuthChooseStoreNameView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AuthChooseStoreNameView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
