import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:library_management_offline_online/controllers/admin_controller.dart';
import 'package:library_management_offline_online/controllers/auth_controller.dart';
import 'package:library_management_offline_online/controllers/user_controller.dart';
import 'package:library_management_offline_online/screens/splash/splash_screen.dart';
import 'package:nb_utils/nb_utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialize();
  await GetStorage.init();
  Get.put(AuthController(), permanent: true);
  Get.put(UserController(), permanent: true);
  Get.put(AdminBookController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
