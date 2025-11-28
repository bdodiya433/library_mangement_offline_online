import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:library_management_offline_online/controllers/auth_controller.dart';
import 'package:library_management_offline_online/core/constants/app_colors_file.dart';
import 'package:library_management_offline_online/core/constants/app_images.dart';
import 'package:library_management_offline_online/core/constants/app_text_styles.dart';
import 'package:library_management_offline_online/screens/auth/signup_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //-----------------GetX Controller --------------
  final controller = Get.put(AuthController());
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
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 35),
        decoration: BoxDecoration(
          color: controller.selectedRole.value == role.toLowerCase()
              ? AppColors.primaryColor
              : AppColors.black26,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          role,
          style: GoogleFonts.raleway(
            color: AppColors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          //--------------------------Background Image--------------------------------------
          Image.asset(AppImages.loginScreen, fit: BoxFit.cover),
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //--------------------------=Email=--------------------------------------
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10, top: 30),
                    child: TextFormField(
                      controller: controller.email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: AppTextStyles.email,
                        labelStyle: GoogleFonts.raleway(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                        filled: true,
                        fillColor: Color.fromARGB(255, 245, 209, 183),
                        prefixIcon: Icon(Icons.email_outlined),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                      ),
                    ),
                  ),
                  //--------------------------=Password=--------------------------------------
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10, top: 25),
                    child: Obx(
                      () => TextFormField(
                        controller: controller.password,
                        obscureText: controller.isPasswordHide.value,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white60,
                          labelText: AppTextStyles.password,
                          labelStyle: GoogleFonts.raleway(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                          prefixIcon: Icon(Icons.lock_outline),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.transparent),
                          ),
                          suffixIcon: IconButton(
                            onPressed: controller.togglePassword,
                            icon: Icon(
                              controller.isPasswordHide.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  //===================================-LogIN Button-=====================================
                  Obx(
                    () => Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10, top: 90),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value ? null : controller.loginUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: Text(
                            AppTextStyles.login,
                            style: GoogleFonts.abyssinicaSil(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  //--------------------------=Register Button --------------------------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppTextStyles.donthaveAcco),
                      TextButton(
                        onPressed: () {
                          Get.to(SignupScreen());
                        },
                        child: Text(
                          AppTextStyles.signUp,
                          style: GoogleFonts.raleway(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  //--------------------------Google SignUp--------------------------------------
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: ElevatedButton.icon(
                      onPressed: controller.googleLogin,
                      icon: Image.asset(AppImages.googleLogo, height: 30, width: 30),
                      label: Text(
                        AppTextStyles.loginWithGoogle,
                        style: TextStyle(
                          fontFamily: "Raleway",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
