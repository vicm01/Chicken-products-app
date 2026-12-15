import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/checkout_controller.dart';
import 'package:chicken_products/controllers/login_controller.dart';
import 'package:chicken_products/controllers/orders_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CheckoutController controller = Get.put(CheckoutController());
  final OrdersController ordersController = Get.find<OrdersController>();
  final Logincontroller loginController = Get.find<Logincontroller>();

  Future<void> _handlePaid() async {
    if (ordersController.orderItems.isEmpty) {
      Get.snackbar(
        "Error",
        "Your order is empty",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    final user = loginController.currentUser.value;
    if (user == null) {
      Get.snackbar(
        "Error",
        "Please log in first",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    final result = await controller.placeOrder(
      userId: user.id,
      items: ordersController.orderItems.map((i) => i.toJson()).toList(),
    );

    if (result["success"] == true) {
      final orderId = result["order_id"] as int;
      ordersController.clearOrder();
      Get.offNamed("/receipt?orderId=$orderId");
    } else {
      Get.snackbar(
        "Order Failed",
        (result["message"] ?? "Unknown error").toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Checkout"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Order Summary',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Obx(() {
                if (ordersController.orderItems.isEmpty) {
                  return const Center(child: Text("Your order is empty"));
                }
                return ListView.separated(
                  itemCount: ordersController.orderItems.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final item = ordersController.orderItems[index];
                    return ListTile(
                      title: Text(
                        '${item.productName} x ${item.quantity} ${item.unit}',
                      ),
                      trailing: Text(
                        'KSh ${item.subtotal.toStringAsFixed(2)}',
                      ),
                    );
                  },
                );
              }),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Obx(
                  () => Text(
                    'KSh ${ordersController.grandTotal.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed:
                      controller.isLoading.value ? null : _handlePaid,
                  child: controller.isLoading.value
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text('Paid'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}