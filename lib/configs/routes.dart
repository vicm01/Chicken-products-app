import 'package:chicken_products/views/add_product.dart';
import 'package:chicken_products/views/admin_login.dart';
import 'package:chicken_products/views/admin_signup.dart';
import 'package:chicken_products/views/checkout.dart';
import 'package:chicken_products/views/dashboard.dart';
import 'package:chicken_products/views/home.dart';
import 'package:chicken_products/views/inventory_history.dart';
import 'package:chicken_products/views/login.dart';
import 'package:chicken_products/views/orders.dart';
import 'package:chicken_products/views/products.dart';
import 'package:chicken_products/views/purchase_history.dart';
import 'package:chicken_products/views/signup.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:chicken_products/views/add_chicken_product.dart';
import 'package:chicken_products/views/receipt.dart';

var myRoutes = [
  // Customer side
  GetPage(name: "/", page: () => const LoginScreen()),
  GetPage(name: "/signup", page: () => const SignupScreen()),
  GetPage(name: "/home", page: () => const HomeScreen()),
  GetPage(name: "/products", page: () => const ProductsScreen()),
  GetPage(name: "/orders", page: () => const OrdersScreen()),
  GetPage(name: "/checkout", page: () => const CheckoutScreen()),
  GetPage(name: "/purchase_history", page: () => const PurchaseHistoryScreen()),
  GetPage(name: "/receipt", page: () => const ReceiptScreen()),

  // Admin side
  GetPage(name: "/admin_login", page: () => const AdminLoginScreen()),
  GetPage(name: "/admin_signup", page: () => const AdminSignupScreen()),
  GetPage(name: "/dashboard", page: () => const DashboardScreen()),
  GetPage(name: "/add_product", page: () => const AddProductScreen()),
  GetPage(name: "/inventory_history", page: () => const InventoryHistoryScreen()),
  GetPage(name: "/add_chicken_product", page: () => const AddChickenProductScreen()),
];