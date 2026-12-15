import 'package:chicken_products/models/user.dart';
import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AdminLoginController extends GetxController {
  var username = "".obs;
  var isLoading = false.obs;
  var currentAdmin = Rxn<User>();

  final store = GetStorage();

  void saveUsername(String username) {
    this.username.value = username;
    store.write("admin_username", username);
  }

  String readUsername() => store.read("admin_username") ?? "";

  Future<ApiResult> login(String username, String password) async {
    isLoading.value = true;
    final result = await ApiService.adminLogin(
      username: username,
      password: password,
    );
    isLoading.value = false;

    if (result.success) {
      currentAdmin.value = result.user;
      saveUsername(username);
    }
    return result;
  }
}