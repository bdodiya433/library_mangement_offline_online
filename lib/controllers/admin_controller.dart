import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_management_offline_online/screens/admin/admin_dashboard_screen.dart';

import '../core/constants/app_snackbar.dart';
import '../core/constants/app_colors_file.dart';
import '../services/admin/admin_book_api.dart';

class AdminBookController extends GetxController {
  // Dashboard / state
  final totalBooks = 0.obs;
  final totalUsers = 0.obs;
  final hasError = false.obs;
  final isLoading = false.obs;

  // Book lists
  final bookList = <dynamic>[].obs;
  final filteredBooks = <dynamic>[].obs;
  // Google Books List
  final googleBooksList = <dynamic>[].obs;

  // Search
  final searchCtrl = TextEditingController();

  // Form controllers
  final nameCtrl = TextEditingController();
  final authorCtrl = TextEditingController();
  final publisherCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final categoryCtrl = TextEditingController(text: "General");

  // Selected files
  final selectedImage = Rx<File?>(null);
  final selectedPdf = Rx<File?>(null);

  Future<void> pickImage() async {
    try {
      // Step 1: pick from gallery
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      final cropped = await ImageCropper().cropImage(
        sourcePath: picked.path,
        aspectRatio: const CropAspectRatio(
          ratioX: 4,
          ratioY: 6, // <-- SAME AS AllBooksScreen
        ),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: "Crop Image",
            toolbarColor: AppColors.black,
            toolbarWidgetColor: AppColors.white,
            hideBottomControls: false,
            lockAspectRatio: false,
          ),
          IOSUiSettings(title: "Crop Image",aspectRatioLockEnabled: true),
          
        ],
      );
      if (cropped != null) {
        selectedImage.value = File(cropped.path);
        update();
      }
    } catch (e) {
      debugPrint("-------------------------------$e");
      AppSnackbar.show(
        title: "Error",
        message: "Failed to pick image",
        background: AppColors.redAccent,
        textColor: AppColors.white,
      );
    }
  }

  Future<void> pickPdf() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      if (result != null) {
        selectedPdf.value = File(result.files.first.path!);
        update(); // ← VERY IMPORTANT
      }
    } catch (e) {
      AppSnackbar.show(
        title: "Error",
        message: "Failed to pick PDF",
        background: AppColors.redAccent,
        textColor: AppColors.white,
      );
    }
  }

  // ------------------- ADD BOOK -------------------
  Future<void> addBook() async {
    if (selectedImage.value == null || selectedPdf.value == null) {
      AppSnackbar.show(
        title: "Error",
        message: "Select image + PDF both",
        background: AppColors.redAccent,
        textColor: AppColors.white,
      );
      return;
    }

    try {
      isLoading(true);

      final ok = await AdminApi.addBook(
        name: nameCtrl.text,
        author: authorCtrl.text,
        publisher: publisherCtrl.text,
        description: descCtrl.text,
        category: categoryCtrl.text,
        image: selectedImage.value!,
        pdfFile: selectedPdf.value!,
      );

      if (ok) {
        clearForm();
        await fetchAllBooks();
        await loadDashboard();
        AppSnackbar.show(
          title: "Success",
          message: "Book Added",
          background: AppColors.green,
          textColor: AppColors.white,
        );
        Get.offAll(() => const AdminDashboardScreen());
      } else {
        AppSnackbar.show(
          title: "Failed",
          message: "Unable to add book",
          background: AppColors.redAccent,
          textColor: AppColors.white,
        );
      }
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteBook(String id) async {
    try {
      isLoading(true);

      final ok = await AdminApi.deleteBook(id);

      if (ok) {
        await fetchAllBooks();
        AppSnackbar.show(
          title: "Deleted",
          message: "Book removed successfully",
          background: AppColors.green,
          textColor: AppColors.white,
        );
      } else {
        AppSnackbar.show(
          title: "Error",
          message: "Delete failed",
          background: AppColors.redAccent,
          textColor: AppColors.white,
        );
      }
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchAllBooks() async {
    try {
      isLoading(true);
      hasError(false);

      final list = await AdminApi.getAllBooks();

      bookList.clear(); // ⭐ OLD DATA DELETE
      filteredBooks.clear(); // ⭐ OLD DATA DELETE

      bookList.assignAll(list);
      filteredBooks.assignAll(list);
    } catch (e) {
      hasError(true);
    } finally {
      isLoading(false);
    }
    update();
  }

  // ------------------- DASHBOARD -------------------
  Future<void> loadDashboard() async {
    try {
      isLoading(true);
      hasError(false);

      totalBooks.value = await AdminApi.getBooksCount();
      totalUsers.value = await AdminApi.getUsersCount();
    } catch (e) {
      hasError(true);
    } finally {
      isLoading(false);
      update();
    }
  }

  // ------------------- SEARCH -------------------
  void applySearch(String q) {
    q = q.toLowerCase();

    filteredBooks.assignAll(
      q.isEmpty
          ? bookList
          : bookList.where(
              (book) =>
                  (book["name"] ?? "").toLowerCase().contains(q) ||
                  (book["author"] ?? "").toLowerCase().contains(q),
            ),
    );

    update();
  }

  // ------------------- CLEAR FORM -------------------
  void clearForm() {
    nameCtrl.clear();
    authorCtrl.clear();
    publisherCtrl.clear();
    descCtrl.clear();
    categoryCtrl.text = "General";
    selectedImage.value = null;
    selectedPdf.value = null;
    update();
  }

  @override
  void onInit() {
    fetchAllBooks();
    loadDashboard();
    super.onInit();
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    authorCtrl.dispose();
    publisherCtrl.dispose();
    descCtrl.dispose();
    searchCtrl.dispose();
    super.onClose();
  }
}
