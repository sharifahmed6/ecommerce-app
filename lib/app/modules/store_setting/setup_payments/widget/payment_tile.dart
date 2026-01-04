import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentTile extends StatelessWidget {
  final Widget logo;
  final String title;
  final bool connected;
  final VoidCallback onConnect;
  final VoidCallback onDisconnect;

  const PaymentTile({
    super.key,
    required this.logo,
    required this.title,
    required this.connected,
    required this.onConnect,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          logo,
          const SizedBox(width: 12),

          /// Title
          Expanded(
            child: Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),

          /// Button (Figma style)
          connected
              ? OutlinedButton(
            onPressed: onDisconnect,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xff2563EB)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text("Connected"),
          )
              : ElevatedButton(
            onPressed: onConnect,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff2563EB),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text("Connect"),
          ),
        ],
      ),
    );
  }
}
