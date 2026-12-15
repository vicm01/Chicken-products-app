import 'package:chicken_products/models/product.dart';
import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class ProductsController extends GetxController {
  var isLoading = false.obs;
  var products = <Product>[].obs;
  var errorMessage = "".obs;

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
      errorMessage.value = "No products available or server unreachable";
    } else {
      products.value = result;
    }
  }
}