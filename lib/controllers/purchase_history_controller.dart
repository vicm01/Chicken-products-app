import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class PurchaseHistoryController extends GetxController {
  var isLoading = false.obs;
  var orders = <Map<String, dynamic>>[].obs;
  var errorMessage = "".obs;

  Future<void> loadOrders(int userId) async {
    isLoading.value = true;
    errorMessage.value = "";

    final result = await ApiService.getOrders(userId);

    isLoading.value = false;
    if (result.isEmpty) {
      errorMessage.value = "No purchases yet";
    } else {
      orders.value = result;
    }
  }
}