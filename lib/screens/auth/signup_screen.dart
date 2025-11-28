import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:library_management_offline_online/controllers/auth_controller.dart';
import 'package:library_management_offline_online/core/constants/app_colors_file.dart';
import 'package:library_management_offline_online/core/constants/app_images.dart';
import 'package:library_management_offline_online/core/constants/app_text_styles.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final controller = Get.find<AuthController>();
  @override
  void initState() {
    super.initState();
  }

  //------------------Focuse Boder-------------------
  OutlineInputBorder focusedBorder = OutlineInputBorder(borderSide: BorderSide(width: 3.0));

  //-------------------- Enabled Border-------------------
  OutlineInputBorder enabledBorder = OutlineInputBorder(borderSide: BorderSide(width: 1.5));
  //----------------------disabledBorder-------------------
  OutlineInputBorder disabledBorder = OutlineInputBorder(borderSide: BorderSide(width: 0.0));
  Widget roleButton(String role) {
    return GestureDetector(
      onTap: () => controller.selectedRole.value = role.toLowerCase(),
      child: Container(
        height: 48,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 35),
        decoration: BoxDecoration(
          color: controller.selectedRole.value == role.toLowerCase()
              ? AppColors.primaryColor
              : AppColors.black26,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          role,
          style: GoogleFonts.raleway(
            color: AppColors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.black),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImages.registerScreen,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ==================== ROLE SELECTOR ====================
                Padding(
                  padding: const EdgeInsets.only(top: 70, bottom: 10),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        roleButton(AppTextStyles.user,),
                        SizedBox(width: 20),
                        roleButton(AppTextStyles.admin),
                      ],
                    ),
                  ),
                ),
            
                // =================== FULL NAME ===================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: TextFormField(
                    controller: controller.fullName,
                    decoration: InputDecoration(
                      labelText: AppTextStyles.fullName,
                      enabledBorder: enabledBorder,
                      focusedBorder: focusedBorder,
                      disabledBorder: disabledBorder,
                    ),
                  ),
                ),
            
                // =================== PHONE ===================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                  child: TextFormField(
                    controller: controller.phone,
                    decoration: InputDecoration(
                      labelText: AppTextStyles.phone,
                      enabledBorder: enabledBorder,
                      focusedBorder: focusedBorder,
                      disabledBorder: disabledBorder,
                    ),
                  ),
                ),
            
                // =================== EMAIL ===================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: TextFormField(
                    controller: controller.email,
                    decoration: InputDecoration(
                      labelText: AppTextStyles.email,
                      enabledBorder: enabledBorder,
                      focusedBorder: focusedBorder,
                      disabledBorder: disabledBorder,
                    ),
                  ),
                ),
            
                // =================== PASSWORD ===================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: TextFormField(
                    controller: controller.password,
                    decoration: InputDecoration(
                      labelText: AppTextStyles.password,
                      enabledBorder: enabledBorder,
                      focusedBorder: focusedBorder,
                      disabledBorder: disabledBorder,
                    ),
                  ),
                ),
            
              
                Obx(() {
                  if (controller.selectedRole.value == "admin") {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      child: TextFormField(
                        controller: controller.adminSecret,
                        decoration: InputDecoration(
                          labelText: "Admin Secret",
                          enabledBorder: enabledBorder,
                          focusedBorder: focusedBorder,
                          disabledBorder: disabledBorder,
                        ),
                      ),
                    );
                  }
                  return SizedBox();
                }),
            
                // ================= SIGNUP BUTTON ====================
                Padding(
                  padding: const EdgeInsets.only(right: 10,left: 10,bottom: 40),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (controller.selectedRole.value == "admin") {
                          controller.registerAdmin(controller.adminSecret.text.trim());
                        } else {
                          controller.registerUser();
                        }
                      },
            
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
                      child: Text(
                        "Sign Up",
                        style: GoogleFonts.abyssinicaSil(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            
                // ================= GOOGLE SIGNUP ====================
                ElevatedButton.icon(
                  onPressed: controller.googleLogin,
                  icon: Image.asset(AppImages.googleLogo, height: 28),
                  label: const Text("Sign Up with Google"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
