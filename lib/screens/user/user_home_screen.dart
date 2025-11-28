import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management_offline_online/controllers/auth_controller.dart';
import 'package:library_management_offline_online/controllers/user_controller.dart';
import 'package:library_management_offline_online/core/constants/app_colors_file.dart';


class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  final authController = Get.find<AuthController>();
  final controller  = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User dashBord"),
        leading: IconButton(
          onPressed: () {
            authController.logout();
          },
          icon: Icon(Icons.exit_to_app, color: AppColors.redAccent),
        ),
      ),
    );
  }
}
