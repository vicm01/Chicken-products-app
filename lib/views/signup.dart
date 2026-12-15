import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController firstNameController = TextEditingController();
TextEditingController lastNameController = TextEditingController();
TextEditingController phoneController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();
SignupController signupController = Get.put(SignupController());

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  Future<void> _handleSignup() async {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        emailController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (!emailController.text.contains("@")) {
      Get.snackbar(
        "Invalid Email",
        "Please enter a valid email address",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordController.text.length < 6) {
      Get.snackbar(
        "Weak Password",
        "Password must be at least 6 characters long",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
      );
      return;
    }

    final result = await signupController.signup(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      username: usernameController.text.trim(),
      password: passwordController.text,
    );

    if (result.success) {
      Get.snackbar(
        "Success",
        "Account created for ${firstNameController.text} ${lastNameController.text}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      firstNameController.clear();
      lastNameController.clear();
      phoneController.clear();
      emailController.clear();
      usernameController.clear();
      passwordController.clear();
      Get.offAllNamed("/");
    } else {
      Get.snackbar(
        "Signup Failed",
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
      body: SingleChildScrollView(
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
            _label("ENTER YOUR FIRST NAME"),
            _field(firstNameController, "FIRST NAME"),
            const SizedBox(height: 15),
            _label("ENTER YOUR LAST NAME"),
            _field(lastNameController, "LAST NAME"),
            const SizedBox(height: 15),
            _label("ENTER YOUR PHONE NUMBER"),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "PHONE NUMBER",
                border: const OutlineInputBorder(),
                fillColor: secondaryColor,
                filled: true,
                prefixIcon: const Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 15),
            _label("ENTER YOUR EMAIL ADDRESS"),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: "EMAIL ADDRESS",
                border: const OutlineInputBorder(),
                fillColor: secondaryColor,
                filled: true,
                prefixIcon: const Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 15),
            _label("ENTER YOUR USERNAME"),
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                hintText: "USERNAME",
                border: const OutlineInputBorder(),
                fillColor: secondaryColor,
                filled: true,
                prefixIcon: const Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 15),
            _label("ENTER YOUR PASSWORD"),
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
                    signupController.isLoading.value ? null : _handleSignup,
                color: primaryColor,
                height: 50,
                minWidth: double.infinity,
                child: signupController.isLoading.value
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        "signup",
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text("Already have an account?"),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Text(
                    "Login",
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

  Widget _label(String text) => Text(
        text,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          color: primaryColor,
        ),
      );

  Widget _field(TextEditingController c, String hint) => TextField(
        controller: c,
        decoration: InputDecoration(
          hintText: hint,
          border: const OutlineInputBorder(),
          fillColor: secondaryColor,
          filled: true,
        ),
      );
}