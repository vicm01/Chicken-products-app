import 'package:chicken_products/configs/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const ChickenProductsApp());
}

class ChickenProductsApp extends StatelessWidget {
  const ChickenProductsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Chicken Products",
      initialRoute: "/",
      getPages: myRoutes,
      debugShowCheckedModeBanner: false,
    );
  }
}