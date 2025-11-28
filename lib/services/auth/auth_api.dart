import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class AuthApi {
  static const String baseUrl = "http://192.168.0.129:8000";

  // ---------------- USER REGISTER ----------------
  static Future<Map<String, dynamic>> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String phone,

  }) async {
    final url = Uri.parse("$baseUrl/auth/register");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "full_name": fullName,
        "email": email,
        "password": password,
        "phone": phone,
      }),
    );

    debugPrint("USER REGISTER STATUS: ${response.statusCode}");

    return {"status": response.statusCode, "data": jsonDecode(response.body)};
  }

 static Future<Map<String, dynamic>> registerAdmin({
  required String fullName,
  required String email,
  required String password,
  required String phone,
  required String adminSecret,
}) async {
  final url = Uri.parse("$baseUrl/auth/admin-register");

  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "full_name": fullName,
      "email": email,
      "password": password,
      "phone": phone,
      "admin_key": adminSecret,   // IMPORTANT
    }),
  );

  return {"status": response.statusCode, "data": jsonDecode(response.body)};
}


  // ---------------- LOGIN ----------------
  static Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("$baseUrl/auth/login");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    debugPrint("LOGIN STATUS: ${response.statusCode}");

    return {"status": response.statusCode, "data": jsonDecode(response.body)};
  }

  // ---------------- GOOGLE LOGIN ----------------
  static Future<Map<String, dynamic>> googleLogin({
    required String fullName,
    required String email,
    String? photoUrl,
  }) async {
    final url = Uri.parse("$baseUrl/auth/google-login");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "full_name": fullName,
          "email": email,
          "photo_url": photoUrl ?? "",
        }),
      );

      debugPrint("GOOGLE LOGIN STATUS: ${response.statusCode}");

      return {
        "status": response.statusCode,
        "data": jsonDecode(response.body),
      };
    } catch (e) {
      return {"status": 500, "message": e.toString()};
    }
  }
  

  // ---------------- LOGOUT (Local Only) ----------------
  static Future<bool> logout() async {
    // Only clearing local storage (API logout not needed)
    debugPrint("LOGOUT CALLED");
    return true;
  }
}
