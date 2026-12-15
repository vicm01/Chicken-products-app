import 'package:chicken_products/models/order_item.dart';
import 'package:chicken_products/models/product.dart';
import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class OrdersController extends GetxController {
  var isLoading = false.obs;
  var products = <Product>[].obs;
  var orderItems = <OrderItem>[].obs;
  var selectedProduct = Rxn<Product>();
  var errorMessage = "".obs;

  String lastError = "";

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
      errorMessage.value = "Could not load products from server";
    } else {
      products.value = result;
    }
  }

  void selectProduct(Product? product) {
    selectedProduct.value = product;
  }

  bool addItem(int quantity) {
    lastError = "";

    final product = selectedProduct.value;
    if (product == null) {
      lastError = "Please select an item first";
      return false;
    }

    if (quantity <= 0) {
      lastError = "Enter a valid quantity (whole number > 0)";
      return false;
    }

    orderItems.add(OrderItem(
      productId: product.id,
      productName: product.name,
      unit: product.unit,
      unitPrice: product.price,
      quantity: quantity,
    ));

    selectedProduct.value = null;
    return true;
  }

  void removeItem(int index) {
    if (index >= 0 && index < orderItems.length) {
      orderItems.removeAt(index);
    }
  }

  void clearOrder() {
    orderItems.clear();
    selectedProduct.value = null;
    lastError = "";
  }

  double get grandTotal =>
      orderItems.fold(0.0, (sum, item) => sum + item.subtotal);
}