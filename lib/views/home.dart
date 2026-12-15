import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = Get.find<Logincontroller>();

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Chicken Products"),
        backgroundColor: primaryColor,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () {
              loginController.store.remove("username");
              loginController.currentUser.value = null;
              Get.offAllNamed("/");
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;

            final boxes = [
              _ActionBox(
                message: "Chicken Products",
                buttonLabel: "Browse Products",
                icon: Icons.shopping_basket,
                onPressed: () => Get.toNamed("/products"),
              ),
              _ActionBox(
                message: "View your purchase history",
                buttonLabel: "View History",
                icon: Icons.receipt_long,
                onPressed: () => Get.toNamed("/purchase_history"),
              ),
              _ActionBox(
                message: "View the available stock",
                buttonLabel: "Current Stock",
                icon: Icons.inventory_2,
                onPressed: () => Get.toNamed("/inventory_history"),
              ),
            ];

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: boxes[0]),
                  const SizedBox(width: 16),
                  Expanded(child: boxes[1]),
                  const SizedBox(width: 16),
                  Expanded(child: boxes[2]),
                ],
              );
            }

            return Column(
              children: [
                Expanded(child: boxes[0]),
                const SizedBox(height: 16),
                Expanded(child: boxes[1]),
                const SizedBox(height: 16),
                Expanded(child: boxes[2]),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ActionBox extends StatelessWidget {
  final String message;
  final String buttonLabel;
  final IconData icon;
  final VoidCallback onPressed;

  const _ActionBox({
    required this.message,
    required this.buttonLabel,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: primaryColor),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: onPressed,
                child: Text(buttonLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}