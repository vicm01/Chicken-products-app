import 'package:chicken_products/models/product.dart';
import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class InventoryHistoryController extends GetxController {
  var isLoading = false.obs;
  var products = <Product>[].obs;
  var errorMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadInventory();
  }

  Future<void> loadInventory() async {
    isLoading.value = true;
    errorMessage.value = "";

    final result = await ApiService.getProducts();

    isLoading.value = false;
    if (result.isEmpty) {
      errorMessage.value = "No inventory found or server unreachable";
    } else {
      products.value = result;
    }
  }

  /// Total inventory value = sum of (price × stock) for all products.
  double get totalInventoryValue =>
      products.fold(0.0, (sum, p) => sum + (p.price * p.stock));
}