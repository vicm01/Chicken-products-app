import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/add_chicken_product_controller.dart';
import 'package:chicken_products/models/product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddChickenProductScreen extends StatelessWidget {
  const AddChickenProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddChickenProductController());

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Add Chicken Product"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return  Center(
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
                    onPressed: controller.loadProducts,
                    child: const Text("Retry"),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return _ProductEditCard(
              key: ValueKey(product.id),
              product: product,
              controller: controller,
            );
          },
        );
      }),
    );
  }
}

class _ProductEditCard extends StatefulWidget {
  final Product product;
  final AddChickenProductController controller;

  const _ProductEditCard({
    super.key,
    required this.product,
    required this.controller,
  });

  @override
  State<_ProductEditCard> createState() => _ProductEditCardState();
}

class _ProductEditCardState extends State<_ProductEditCard> {
  late final TextEditingController _priceController;
  late final TextEditingController _stockController;

  @override
  void initState() {
    super.initState();
    _priceController =
        TextEditingController(text: widget.product.price.toStringAsFixed(0));
    _stockController =
        TextEditingController(text: widget.product.stock.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  void _showSnack(String message, {required bool success}) {
    Get.snackbar(
      success ? "Success" : "Error",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: success ? Colors.green : Colors.redAccent,
      colorText: Colors.white,
    );
  }

  Future<void> _save() async {
    final priceText = _priceController.text.trim();
    final stockText = _stockController.text.trim();

    double? price;
    double? stock;

    if (priceText.isNotEmpty) {
      price = double.tryParse(priceText);
      if (price == null || price <= 0) {
        _showSnack("Price must be a positive number", success: false);
        return;
      }
    }

    if (stockText.isNotEmpty) {
      stock = double.tryParse(stockText);
      if (stock == null || stock < 0) {
        _showSnack("Stock must be zero or a positive number", success: false);
        return;
      }
    }

    if (price == null && stock == null) {
      _showSnack("Enter a price or stock to update", success: false);
      return;
    }

    final ok = await widget.controller.saveProduct(
      product: widget.product,
      price: price,
      stock: stock,
    );

    if (ok) {
      _showSnack("${widget.product.name} updated successfully", success: true);
    } else {
      _showSnack("Failed to update ${widget.product.name}", success: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row: image + name + unit (unit read-only)
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: widget.product.imageUrl != null &&
                          widget.product.imageUrl!.isNotEmpty
                      ? Image.asset(
                          widget.product.imageUrl!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _imageFallback(),
                        )
                      : _imageFallback(),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.product.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Unit: ${widget.product.unit} (not editable)",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Editable price + stock fields
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _priceController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: 'Price (Ksh)',
                      filled: true,
                      fillColor: secondaryColor,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _stockController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: 'Stock (${widget.product.unit})',
                      filled: true,
                      fillColor: secondaryColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Per-product save button with loading state
            Obx(() {
              final saving =
                  widget.controller.savingProductId.value == widget.product.id;
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: saving ? null : _save,
                  child: saving
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text("Save"),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _imageFallback() => Container(
        width: 80,
        height: 80,
        color: primaryColor.withOpacity(0.15),
        child: Icon(Icons.set_meal, size: 40, color: primaryColor),
      );
}