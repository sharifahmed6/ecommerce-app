import 'package:flutter/material.dart';

class PaymentModel {
  final String id;
  final String name;
  final String imagePath;

  bool connected;
  bool requiresPhone;
  String? phone;

  PaymentModel({
    required this.id,
    required this.name,
    required this.imagePath,
    this.connected = false,
    this.requiresPhone = false,
    this.phone,
  });
}
