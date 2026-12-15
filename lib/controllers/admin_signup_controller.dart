import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';

class AdminSignupController extends GetxController {
  var isLoading = false.obs;

  Future<ApiResult> signup({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String username,
    required String password,
  }) async {
    isLoading.value = true;
    final result = await ApiService.adminSignup(
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      email: email,
      username: username,
      password: password,
    );
    isLoading.value = false;
    return result;
  }
}