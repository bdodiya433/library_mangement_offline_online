import 'dart:io';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:library_management_offline_online/services/book_api.dart';

class UserController extends GetxController {
  final nameCtrl = TextEditingController();
  final authorCtrl = TextEditingController();
  final publisherCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final categoryCtrl = TextEditingController(text: "General");

  File? coverImage;
  File? pdfFile;

  var isLoading = false.obs;

  //--------------------Pick Cover Image------------------
  Future<void> pickCoverImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null) {
      coverImage = File(result.files.single.path!);
      update();
    }
  }

  //--------------------Pick PDF + Auto Detect------------------
  Future<void> pickPdfAndDetect() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      pdfFile = File(result.files.single.path!);

      final data = await BookApi.autoDetect(pdfFile!);
      nameCtrl.text = data["title"] ?? "";
      authorCtrl.text = data["author"] ?? "";
      update();
    }
  }

  //--------------------Submit Add Book----------------------
  Future<bool> submitBook() async {
    if (coverImage == null || pdfFile == null) {
      Get.snackbar("Error", "Please select cover image and PDF file");
      return false;
    }

    isLoading(true);

    final ok = await BookApi.addBook(
      name: nameCtrl.text,
      author: authorCtrl.text,
      publisher: publisherCtrl.text,
      description: descCtrl.text,
      category: categoryCtrl.text,
      coverImage: coverImage!,
      pdfFile: pdfFile!,
    );

    isLoading(false);

    if (ok) clearForm();

    return ok;
  }

  //--------------------Clear Form----------------------
  void clearForm() {
    nameCtrl.clear();
    authorCtrl.clear();
    publisherCtrl.clear();
    descCtrl.clear();
    categoryCtrl.text = "General";
    coverImage = null;
    pdfFile = null;
    update();
  }
}
