import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {
  var isLoading = false.obs;

  Future<Map<String, dynamic>> placeOrder({
    required int userId,
    required List<Map<String, dynamic>> items,
  }) async {
    isLoading.value = true;
    final result = await ApiService.placeOrder(userId: userId, items: items);
    isLoading.value = false;
    return result;
  }
}