import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/login_controller.dart';
import 'package:chicken_products/controllers/purchase_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PurchaseHistoryScreen extends StatefulWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  final PurchaseHistoryController controller =
      Get.put(PurchaseHistoryController());

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final login = Get.find<Logincontroller>();
    final user = login.currentUser.value;
    if (user != null) {
      await controller.loadOrders(user.id);
    } else {
      controller.errorMessage.value = "Please log in to view history";
    }
  }

  String _formatDate(String? iso) {
    if (iso == null || iso.isEmpty) return "";
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso;
    // Format: yyyy-MM-dd HH:mm
    String two(int n) => n.toString().padLeft(2, '0');
    return "${dt.year}-${two(dt.month)}-${two(dt.day)} ${two(dt.hour)}:${two(dt.minute)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Purchase History"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: primaryColor),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _load,
                    child: const Text("Retry"),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.orders.length,
          itemBuilder: (context, index) {
            final order = controller.orders[index];
            final orderId = order["id"];
            final total = (order["total"] as num?)?.toDouble() ?? 0.0;
            final createdAt = _formatDate(order["created_at"]?.toString());

            return Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: CircleAvatar(
                  backgroundColor: primaryColor.withOpacity(0.15),
                  child: Icon(Icons.receipt_long, color: primaryColor),
                ),
                title: Text(
                  "Order #$orderId",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(createdAt,
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade700)),
                    const SizedBox(height: 2),
                    Text(
                      "Ksh ${total.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.toNamed("/receipt?orderId=$orderId");
                },
              ),
            );
          },
        );
      }),
    );
  }
}