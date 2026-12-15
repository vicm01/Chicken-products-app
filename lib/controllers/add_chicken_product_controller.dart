import 'package:chicken_products/models/product.dart';
import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class AddChickenProductController extends GetxController {
  var isLoading = false.obs;
  var products = <Product>[].obs;
  var errorMessage = "".obs;

  // Per-product saving flag so only that card shows a spinner
  var savingProductId = RxnInt();

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  Future<void> loadProducts() async {
    isLoading.value = true;
    errorMessage.value = "";

    final result = await ApiService.getProducts();

    isLoading.value = false;
    if (result.isEmpty) {
      errorMessage.value = "No products found or server unreachable";
    } else {
      products.value = result;
    }
  }

  /// Update a single product's price and stock.
  /// Returns true on success, false otherwise.
  Future<bool> saveProduct({
    required Product product,
    double? price,
    double? stock,
  }) async {
    savingProductId.value = product.id;

    final result = await ApiService.updateProduct(
      id: product.id,
      price: price,
      stock: stock,
    );

    savingProductId.value = null;

    if (result.success) {
      // Refresh the product's values locally (so card shows current inventory)
      final index = products.indexWhere((p) => p.id == product.id);
      if (index != -1) {
        final old = products[index];
        products[index] = Product(
          id: old.id,
          name: old.name,
          description: old.description,
          price: price ?? old.price,
          unit: old.unit,
          imageUrl: old.imageUrl,
          stock: stock ?? old.stock,
        );
      }
      return true;
    }
    return false;
  }

  /// Optional: reload all products from server (e.g., after save to be sure)
  Future<void> refresh() => loadProducts();
}