import 'dart:io';
import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:library_management_offline_online/model/common/book_model.dart';

class BookApi {
static const String baseUrl = "http://192.168.0.129:8000";

  // ----------------- AUTO DETECT FROM PDF -----------------
  static Future<Map<String, String>> autoDetect(File pdfFile) async {
    var request =
        http.MultipartRequest("POST", Uri.parse("$baseUrl/books/detect"));

    request.files.add(
      await http.MultipartFile.fromPath("pdf", pdfFile.path),
    );

    var response = await request.send();
    final body = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      return Map<String, String>.from(jsonDecode(body));
    }

    return {"title": "", "author": ""};
  }

  // ----------------- ADD BOOK -----------------
  static Future<bool> addBook({
    required String name,
    required String author,
    required String publisher,
    required String description,
    required String category,
    required File coverImage,
    required File pdfFile,
  }) async {
    var request =
        http.MultipartRequest("POST", Uri.parse("$baseUrl/books/add"));

    request.fields["name"] = name;
    request.fields["author"] = author;
    request.fields["publisher"] = publisher;
    request.fields["description"] = description;
    request.fields["category"] = category;

    request.files.add(
      await http.MultipartFile.fromPath("cover_image", coverImage.path),
    );

    request.files.add(
      await http.MultipartFile.fromPath("book_pdf", pdfFile.path),
    );

    var response = await request.send();
    return response.statusCode == 200;
  }
  //---------------------------Get all Books---------------------------------
  static Future<List<BookModel>> getBooks() async {
    final  url = Uri.parse("$baseUrl/books/all");
    try {
      final response= await  http.get(url);
      if (response.statusCode == 200) {
        final  jsonList =  jsonDecode(response.body);
        return (jsonList as List ).map((i)=>BookModel.fromJson(i)).toList();

      }else{
        debugPrint("GetBooks Error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      debugPrint("GetBooks Exception: $e");
      return [];
    }
  }
}
