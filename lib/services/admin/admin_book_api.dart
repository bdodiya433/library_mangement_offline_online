import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AdminApi {
  static const String baseUrl = "http://192.168.0.129:8000";
  static Future<bool> addBook({
    required String name,
    required String author,
    required String publisher,
    required String description,
    required String category,
    required File image,
    required File pdfFile,
  }) async {
    var uri = Uri.parse("$baseUrl/books/add");

    var request = http.MultipartRequest('POST', uri);

    request.fields['name'] = name;
    request.fields['author'] = author;
    request.fields['publisher'] = publisher;
    request.fields['description'] = description;
    request.fields['category'] = category;

    // IMPORTANT: backend field name = "cover_image"
    request.files.add(await http.MultipartFile.fromPath('cover_image', image.path));

    // IMPORTANT: backend field name = "pdf"
    request.files.add(await http.MultipartFile.fromPath('pdf', pdfFile.path));

    var response = await request.send();
    return response.statusCode == 200;
  }

  // ------------------ GET ALL BOOKS ------------------
  static Future<List> getAllBooks() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/books/"));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      debugPrint("GET ALL BOOKS ERROR: $e");
    }
    return [];
  }

  // ------------------ DELETE BOOK ------------------
  static Future<bool> deleteBook(String id) async {
    try {
      final response = await http.delete(Uri.parse("$baseUrl/books/$id"));

      debugPrint("DELETE STATUS: ${response.statusCode}");
      return response.statusCode == 200;
    } catch (e) {
      debugPrint("DELETE BOOK ERROR: $e");
      return false;
    }
  }

  static Future<int> getBooksCount() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl/books/count"));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return data["total_books"] ?? 0; // FIXED
      }
    } catch (e) {
      debugPrint("COUNT ERROR: $e");
    }
    return 0;
  }

  static Future<int> getUsersCount() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl/auth/user-count"));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return data["total_users"] ?? 0; // FIXED
      }
    } catch (e) {
      debugPrint("USER COUNT ERROR: $e");
    }
    return 0;
  }
  
}
