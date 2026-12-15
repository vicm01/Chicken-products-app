import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();
Logincontroller logincontroller = Get.put(Logincontroller(), permanent: true);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    usernameController.text = logincontroller.readUsername();
    passwordController.clear();
  }

  Future<void> _handleLogin() async {
    final username = usernameController.text.trim();
    final password = passwordController.text;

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

    final result = await logincontroller.login(username, password);

    if (result.success) {
      Get.snackbar(
        "Login",
        "Welcome back, ${result.user?.firstName ?? username}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: primaryColor,
        colorText: Colors.white,
      );
      Get.offAllNamed("/home");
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
        title: const Text("Chicken Products"),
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
              "ENTER YOUR USERNAME",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: primaryColor,
              ),
            ),
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                hintText: "FIRST NAME AND LAST NAME",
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
              controller: passwordController,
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
                onPressed:
                    logincontroller.isLoading.value ? null : _handleLogin,
                color: primaryColor,
                height: 50,
                minWidth: double.infinity,
                child: logincontroller.isLoading.value
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        "login",
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text("No account?"),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () => Get.toNamed("/signup"),
                  child: Text(
                    "Register",
                    style: TextStyle(color: primaryColor),
                  ),
                ),
                const Spacer(),
                const Text("Forgot password"),
                const SizedBox(width: 5),
                Text(
                  "Recover",
                  style: TextStyle(color: primaryColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}