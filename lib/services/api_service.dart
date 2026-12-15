import 'dart:convert';
import 'package:chicken_products/models/product.dart';
import 'package:chicken_products/models/user.dart';
import 'package:http/http.dart' as http;

class ApiResult {
  final bool success;
  final String message;
  final User? user;

  ApiResult({required this.success, required this.message, this.user});
}

class ApiService {
  static const String baseUrl = "http://localhost/chicken_api";

  static Future<ApiResult> signup({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/signup.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "first_name": firstName,
          "last_name": lastName,
          "phone": phone,
          "email": email,
          "username": username,
          "password": password,
        }),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return ApiResult(
        success: data["success"] == true,
        message: (data["message"] ?? "Unknown error").toString(),
      );
    } catch (e) {
      return ApiResult(success: false, message: "Network error: $e");
    }
  }

  static Future<ApiResult> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username, "password": password}),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      User? user;
      if (data["success"] == true && data["user"] != null) {
        user = User.fromJson(data["user"] as Map<String, dynamic>);
      }
      return ApiResult(
        success: data["success"] == true,
        message: (data["message"] ?? "Unknown error").toString(),
        user: user,
      );
    } catch (e) {
      return ApiResult(success: false, message: "Network error: $e");
    }
  }

  static Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/get_products.php"),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data["success"] != true) return [];

      final list = (data["products"] as List<dynamic>? ?? []);
      return list
          .map((p) => Product.fromJson(p as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  static Future<ApiResult> adminSignup({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/admin_signup.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "first_name": firstName,
          "last_name": lastName,
          "phone": phone,
          "email": email,
          "username": username,
          "password": password,
        }),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return ApiResult(
        success: data["success"] == true,
        message: (data["message"] ?? "Unknown error").toString(),
      );
    } catch (e) {
      return ApiResult(success: false, message: "Network error: $e");
    }
  }

  static Future<ApiResult> adminLogin({
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/admin_login.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username, "password": password}),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      User? admin;
      if (data["success"] == true && data["admin"] != null) {
        admin = User.fromJson(data["admin"] as Map<String, dynamic>);
      }
      return ApiResult(
        success: data["success"] == true,
        message: (data["message"] ?? "Unknown error").toString(),
        user: admin,
      );
    } catch (e) {
      return ApiResult(success: false, message: "Network error: $e");
    }
  }
    static Future<ApiResult> updateProduct({
    required int id,
    double? price,
    double? stock,
  }) async {
    try {
      final body = <String, dynamic>{"id": id};
      if (price != null) body["price"] = price;
      if (stock != null) body["stock"] = stock;

      final response = await http.post(
        Uri.parse("$baseUrl/update_product.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return ApiResult(
        success: data["success"] == true,
        message: (data["message"] ?? "Unknown error").toString(),
      );
    } catch (e) {
      return ApiResult(success: false, message: "Network error: $e");
    }
  }
    static Future<Map<String, dynamic>> placeOrder({
    required int userId,
    required List<Map<String, dynamic>> items,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/place_order.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"user_id": userId, "items": items}),
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      return {"success": false, "message": "Network error: $e"};
    }
  }

  static Future<Map<String, dynamic>> getOrder(int orderId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/get_order.php?order_id=$orderId"),
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      return {"success": false, "message": "Network error: $e"};
    }
  }
    static Future<List<Map<String, dynamic>>> getOrders(int userId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/get_orders.php?user_id=$userId"),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data["success"] != true) return [];

      return (data["orders"] as List<dynamic>? ?? [])
          .map((o) => o as Map<String, dynamic>)
          .toList();
    } catch (e) {
      return [];
    }
  }
}