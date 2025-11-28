import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AppSnackbar {
  static void show({
    required String title,
    required String message,
    Color background = Colors.blue,
    Color textColor = Colors.white,
    IconData? icon,
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: background,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
      icon: icon != null ? Icon(icon, color: textColor) : null,
      titleText: Text(
        title,
        style: GoogleFonts.poppins(
          color: textColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      messageText: Text(
        message,
        style: GoogleFonts.raleway(
          color: textColor,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
      ),
    );
  }
}
