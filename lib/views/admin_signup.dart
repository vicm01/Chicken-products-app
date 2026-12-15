import 'package:chicken_products/configs/colors.dart';
import 'package:chicken_products/controllers/admin_signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController adminFirstNameController = TextEditingController();
TextEditingController adminLastNameController = TextEditingController();
TextEditingController adminPhoneController = TextEditingController();
TextEditingController adminEmailController = TextEditingController();
TextEditingController adminSignupUsernameController = TextEditingController();
TextEditingController adminSignupPasswordController = TextEditingController();
AdminSignupController adminSignupController = Get.put(AdminSignupController());

class AdminSignupScreen extends StatelessWidget {
  const AdminSignupScreen({super.key});

  Future<void> _handleAdminSignup() async {
    if (adminFirstNameController.text.isEmpty ||
        adminLastNameController.text.isEmpty ||
        adminPhoneController.text.isEmpty ||
        adminEmailController.text.isEmpty ||
        adminSignupUsernameController.text.isEmpty ||
        adminSignupPasswordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (!adminEmailController.text.contains("@")) {
      Get.snackbar(
        "Invalid Email",
        "Please enter a valid email address",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (adminSignupPasswordController.text.length < 6) {
      Get.snackbar(
        "Weak Password",
        "Password must be at least 6 characters long",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
      );
      return;
    }

    final result = await adminSignupController.signup(
      firstName: adminFirstNameController.text.trim(),
      lastName: adminLastNameController.text.trim(),
      phone: adminPhoneController.text.trim(),
      email: adminEmailController.text.trim(),
      username: adminSignupUsernameController.text.trim(),
      password: adminSignupPasswordController.text,
    );

    if (result.success) {
      Get.snackbar(
        "Success",
        "Admin account created for ${adminFirstNameController.text} ${adminLastNameController.text}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      adminFirstNameController.clear();
      adminLastNameController.clear();
      adminPhoneController.clear();
      adminEmailController.clear();
      adminSignupUsernameController.clear();
      adminSignupPasswordController.clear();
      Get.offAllNamed("/admin_login");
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
        title: const Text("Admin Signup"),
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
            _field(adminFirstNameController, "FIRST NAME"),
            const SizedBox(height: 15),
            _label("ENTER YOUR LAST NAME"),
            _field(adminLastNameController, "LAST NAME"),
            const SizedBox(height: 15),
            _label("ENTER YOUR PHONE NUMBER"),
            TextField(
              controller: adminPhoneController,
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
              controller: adminEmailController,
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
              controller: adminSignupUsernameController,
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
              controller: adminSignupPasswordController,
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
                onPressed: adminSignupController.isLoading.value
                    ? null
                    : _handleAdminSignup,
                color: primaryColor,
                height: 50,
                minWidth: double.infinity,
                child: adminSignupController.isLoading.value
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        "Admin Signup",
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text("Already have an admin account?"),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Text(
                    "Admin Login",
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