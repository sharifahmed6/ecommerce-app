import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/modules/order_screen/controllers/order_screen_controller.dart';

class AllProduct extends StatelessWidget {
   AllProduct({super.key});
final  controller = Get.find<OrderScreenController>();
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: controller.orders.length,
      itemBuilder: (context, index) {
        final order = controller.orders[index];

        return GestureDetector(
          onTap: (){
            controller.openOrderDetails(order);
          },
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Customer Details",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Icon(Icons.keyboard_arrow_down),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// Order ID & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Trans ID. ${order['id']}",
                        style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "\$${order['price']}",
                        style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  /// Date & Payment
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        order['date'].toString(),
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const Text(
                        "Paid via Paypal",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// Items & Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.shopping_bag, size: 16),
                          const SizedBox(width: 4),
                          Text("${order['items']} items"),
                        ],
                      ),

                      Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: controller.statusColor(order['status']).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              controller.statusIcon(order['status']),
                              size: 14,
                              color: controller.statusColor(order['status']),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              order['status'],
                              style: TextStyle(
                                color: controller.statusColor(order['status']),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    ;
  }
}
