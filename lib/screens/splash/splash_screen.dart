import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:library_management_offline_online/controllers/auth_controller.dart';
import 'package:library_management_offline_online/core/constants/app_colors_file.dart';
import 'package:library_management_offline_online/core/constants/app_images.dart';
import 'package:library_management_offline_online/core/constants/app_text_styles.dart';
import 'package:library_management_offline_online/screens/admin/admin_dashboard_screen.dart';
import 'package:library_management_offline_online/screens/auth/login_screen.dart';
import 'package:library_management_offline_online/screens/user/user_home_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final auth = Get.find<AuthController>();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (auth.isLoggedIn.value) {
        final role = auth.box.read("role") ?? "user";

        if (role == "admin") {
          Get.offAll(() => const AdminDashboardScreen());
        } else {
          Get.offAll(() => const UserHomeScreen());
        }
      } else {
        Get.offAll(() => const SpalshScreen1());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async=>false ,
      child: Scaffold(
        body: Center(child: Image.asset(AppImages.splashScreen, fit: BoxFit.cover)),
      ),
    );
  }
}

//=======================-SpalshScreen1-===========================
class SpalshScreen1 extends StatelessWidget {
  const SpalshScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(AppImages.splashScreen1, fit: BoxFit.cover),
          Positioned(
            top: 40,
            right: 15,
            child: TextButton(
              onPressed: () {
                Get.offAll(LoginScreen());
              },
              child: Text(
                AppTextStyles.skip,
                style: GoogleFonts.raleway(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40, right: 20, left: 20),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
                onPressed: () {
                  Get.to(SpalshScreen2(), transition: Transition.rightToLeft);
                },
                child: Text(
                  AppTextStyles.next,
                  style: GoogleFonts.raleway(
                    fontSize: 20,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//======================SpalshScreen2==============================
class SpalshScreen2 extends StatelessWidget {
  const SpalshScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(AppImages.splashScreen2, fit: BoxFit.cover),
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: () {
                Get.offAll(LoginScreen());
              },
              child: Text(
                AppTextStyles.skip,
                style: GoogleFonts.raleway(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40, right: 20, left: 20),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
                onPressed: () {
                  Get.to(const SpalshScreen3(), transition: Transition.rightToLeft);
                },
                child: Text(
                  AppTextStyles.next,
                  style: GoogleFonts.raleway(
                    fontSize: 20,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//=====================SpalshScreen3================================
class SpalshScreen3 extends StatelessWidget {
  const SpalshScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(AppImages.splashScreen3, fit: BoxFit.cover),
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: () {
                Get.offAll(LoginScreen());
              },
              child: Text(
                AppTextStyles.skip,
                style: GoogleFonts.raleway(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40, right: 20, left: 20),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
                onPressed: () {
                  Get.to(LoginScreen(), transition: Transition.rightToLeft);
                },
                child: Text(
                  AppTextStyles.next,
                  style: GoogleFonts.raleway(
                    fontSize: 20,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
