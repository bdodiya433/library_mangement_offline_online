import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:library_management_offline_online/screens/admin/admin_dashboard_screen.dart';
import 'package:library_management_offline_online/screens/auth/login_screen.dart';
import 'package:library_management_offline_online/screens/user/user_home_screen.dart';
import 'package:library_management_offline_online/services/auth/auth_api.dart';


class AuthController extends GetxController {
  // ---------------------- Text Controllers ----------------------
  final fullName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phone = TextEditingController();
  final age = TextEditingController();
  // ---------------- ADMIN EXTRA FIELDS ----------------
  final adminSecret = TextEditingController();
  final isAdmin = false.obs;

  // ---------------------- States ----------------------
  final isLoading = false.obs;
  final isPasswordHide = true.obs;
  final isLoggedIn = false.obs;
  final isGoogleLogin = false.obs;


  // ---------------------- Storage ----------------------
  final box = GetStorage();

  // ---------------------- Gender & Role ----------------------
  final selectedRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    selectedRole.value = "";

    // Auto Login
    isLoggedIn.value = box.read("loggedIn") ?? false;
  }

  // ======================= SAVE SESSION =======================
  void saveSession(Map user, String role) {
    box.write("loggedIn", true);
    box.write("role", role);
    box.write("name", user["full_name"]);
    box.write("email", user["email"]);
    isLoggedIn.value = true;
  }

  // ======================= TOGGLE PASSWORD =======================
  void togglePassword() {
    isPasswordHide.value = !isPasswordHide.value;
  }

  // ======================= USER REGISTER =======================
  Future<void> registerUser() async {
    if (fullName.text.isEmpty ||
        email.text.isEmpty ||
        password.text.isEmpty ||
        phone.text.isEmpty ||
        age.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading(true);

    final response = await AuthApi.registerUser(
      fullName: fullName.text.trim(),
      email: email.text.trim(),
      password: password.text.trim(),
      phone: phone.text.trim(),
    );

    isLoading(false);

    if (response["status"] == 200) {
      Get.snackbar("Success", "User Registered Successfully");
      clearAll();
      Get.offAll(const LoginScreen());
    } else {
      Get.snackbar("Error", response["data"]["detail"].toString());
    }
  }

  // ======================= ADMIN REGISTER =======================
  Future<void> registerAdmin(String adminSecret) async {
    if (adminSecret.isEmpty) {
      Get.snackbar("Error", "Please enter Admin Secret Key");
      return;
    }

    if (fullName.text.isEmpty ||
        email.text.isEmpty ||
        password.text.isEmpty ||
        phone.text.isEmpty 
    ) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading(true);

    final response = await AuthApi.registerAdmin(
      fullName: fullName.text.trim(),
      email: email.text.trim(),
      password: password.text.trim(),
      phone: phone.text.trim(),

      adminSecret: adminSecret,
    );

    isLoading(false);

    if (response["status"] == 200) {
      Get.snackbar("Success", "Admin Registered Successfully");
      clearAll();
      Get.offAll(const LoginScreen());
    } else {
      Get.snackbar("Failed", response["data"]["detail"].toString());
    }
  }

 Future<void> loginUser() async {
  if (email.text.isEmpty || password.text.isEmpty) {
    Get.snackbar("Error", "Please enter Email & Password");
    return;
  }

  isLoading(true);

  final response = await AuthApi.loginUser(
    email: email.text.trim(),
    password: password.text.trim(),
  );

  isLoading(false);

  if (response["status"] == 200) {
    
    // ⬇️ Correct place to read user & role
    final user = response["data"]["user"];
    final role = user["role"] ?? "user";

    saveSession(user, role);

    Get.snackbar("Success", "Welcome $role!");

    clearAll();

    // ⬇️ Correct navigation
    if (role == "admin") {
      Get.offAll(() => const AdminDashboardScreen());
    } else {
      Get.offAll(() => const UserHomeScreen());
    }

  } else {
    Get.snackbar("Login Failed", response["data"]["detail"].toString());
  }
}


 // ======================= GOOGLE LOGIN =======================
Future<void> googleLogin() async {
  try {
    isLoading(true);

    GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      isLoading(false);
      return;
    }

    final result = await AuthApi.googleLogin(
      fullName: googleUser.displayName ?? "",
      email: googleUser.email,
      photoUrl: googleUser.photoUrl,
    );

    isLoading(false);

    if (result["status"] == 200) {
      final user = result["data"];
      final role = user["role"];

      saveSession(user, role);

      isGoogleLogin(true);   // <-- IMPORTANT

      Get.snackbar("Success", "Google Login Successful!");

      if (role == "admin") {
        Get.offAll(() => const AdminDashboardScreen());
      } else {
        Get.offAll(() => const UserHomeScreen());
      }
    } else {
      Get.snackbar("Failed", result["message"]);
    }
  } catch (e) {
    isLoading(false);
    Get.snackbar("Error", e.toString());
  }
}


Future<void> logout() async {
  await box.erase();
  isLoggedIn.value = false;

  // Only sign out Google if user logged in with Google
  if (isGoogleLogin.value == true) {
    try {
      await GoogleSignIn().disconnect();  // <-- FIXED
    } catch (_) {}
  }

  isGoogleLogin(false);

  Get.offAll(() => const LoginScreen());
}



  // ======================= CLEAR FIELDS =======================
  void clearAll() {
    fullName.clear();
    email.clear();
    password.clear();
    phone.clear();
    selectedRole.value = "";
  }
}
