import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/admin_login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController adminUsernameController = TextEditingController();
TextEditingController adminPasswordController = TextEditingController();
AdminLoginController adminLoginController = Get.put(AdminLoginController(), permanent: true);

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  @override
  void initState() {
    super.initState();
    adminUsernameController.text = adminLoginController.readUsername();
    adminPasswordController.clear();
  }

  Future<void> _handleAdminLogin() async {
    final username = adminUsernameController.text.trim();
    final password = adminPasswordController.text;

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    final result = await adminLoginController.login(username, password);

    if (result.success) {
      Get.snackbar(
        "Admin Login",
        "Welcome back, ${result.user?.firstName ?? username}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: primaryColor,
        colorText: Colors.white,
      );
      Get.offAllNamed("/dashboard");
    } else {
      Get.snackbar(
        "Login Failed",
        result.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text("Admin Login"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("chicken.jpeg", height: 100, width: 100),
              ],
            ),
            Text(
              "ENTER YOUR ADMIN USERNAME",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: primaryColor,
              ),
            ),
            TextField(
              controller: adminUsernameController,
              decoration: InputDecoration(
                hintText: "ADMIN USERNAME",
                border: const OutlineInputBorder(),
                fillColor: secondaryColor,
                filled: true,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              "ENTER YOUR PASSWORD",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: primaryColor,
              ),
            ),
            TextField(
              controller: adminPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: "YOUR SECRET CODE",
                border: const OutlineInputBorder(),
                fillColor: secondaryColor,
                filled: true,
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: const Icon(Icons.visibility),
              ),
            ),
            const SizedBox(height: 25),
            Obx(
              () => MaterialButton(
                onPressed: adminLoginController.isLoading.value
                    ? null
                    : _handleAdminLogin,
                color: primaryColor,
                height: 50,
                minWidth: double.infinity,
                child: adminLoginController.isLoading.value
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        "Admin Login",
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text("No admin account?"),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () => Get.toNamed("/admin_signup"),
                  child: Text(
                    "Register Admin",
                    style: TextStyle(color: primaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}