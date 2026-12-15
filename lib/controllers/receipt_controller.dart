import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class ReceiptController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = "".obs;

  // Loaded order header
  var order = Rxn<Map<String, dynamic>>();

  // Loaded items
  var items = <Map<String, dynamic>>[].obs;

  Future<void> loadOrder(int orderId) async {
    isLoading.value = true;
    errorMessage.value = "";

    final data = await ApiService.getOrder(orderId);

    isLoading.value = false;

    if (data["success"] == true) {
      order.value = data["order"] as Map<String, dynamic>;
      items.value = (data["items"] as List<dynamic>? ?? [])
          .map((e) => e as Map<String, dynamic>)
          .toList();
    } else {
      errorMessage.value =
          (data["message"] ?? "Could not load order").toString();
    }
  }
}