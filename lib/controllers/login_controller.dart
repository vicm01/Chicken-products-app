import 'package:chicken_products/models/user.dart';
import 'package:chicken_products/services/api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Logincontroller extends GetxController {
  var username = "".obs;
  var isLoading = false.obs;
  var currentUser = Rxn<User>();

  final store = GetStorage();

  void saveUsername(String username) {
    this.username.value = username;
    store.write("username", username);
  }

  String readUsername() => store.read("username") ?? "";

  Future<ApiResult> login(String username, String password) async {
    isLoading.value = true;
    final result = await ApiService.login(
      username: username,
      password: password,
    );
    isLoading.value = false;

    if (result.success) {
      currentUser.value = result.user;
      saveUsername(username);
    }
    return result;
  }
}