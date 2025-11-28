import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management_offline_online/controllers/admin_controller.dart';
import 'package:library_management_offline_online/controllers/auth_controller.dart';
import 'package:library_management_offline_online/screens/admin/add_book_screen.dart';
import 'package:library_management_offline_online/screens/admin/all_books_screen.dart';

import '../../../core/constants/app_colors_file.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final admin = Get.find<AdminBookController>();
  final authCntrl = Get.find<AuthController>();

  // ------------------- QUICK TILE -------------------
  Widget quickTile({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------- DASHBOARD CARD -------------------
  Widget dashboardCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 26,
            child: Icon(icon, size: 28, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Text(
                count.toString(),
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ------------------- UI BUILD -------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => authCntrl.logout(),
          icon: Icon(Icons.exit_to_app, color: AppColors.redAccent),
        ),
        title: const Text("Admin Dashboard"),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Obx(() {
        if (admin.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (admin.hasError.value) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Failed to load dashboard",
                  style: TextStyle(fontSize: 18, color: Colors.red),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: admin.loadDashboard,
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ----------------- Overview -----------------
              const Text(
                "Overview",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: dashboardCard(
                      title: "Total Users",
                      count: admin.totalUsers.value,
                      icon: Icons.people,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: dashboardCard(
                      title: "Total Books",
                      count: admin.totalBooks.value,
                      icon: Icons.book,
                      color: AppColors.disabledBorder,
                    ),
                  ),
                ],
              ),
            
              const SizedBox(height: 30),

              // ----------------- Quick Actions -----------------
              const Text(
                "Quick Actions",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              quickTile(
                title: "Add New Book",
                icon: Icons.add_circle,
                color: AppColors.green,
                onTap: () => Get.to(() => AddBookScreen()),
              ),

              const SizedBox(height: 16),

              quickTile(
                title: "View All Books",
                icon: Icons.library_books,
                color: Colors.orange,
                onTap: () => Get.to(() => AllBooksScreen()),
              ),
            ],
          ),
        );
      }),
    );
  }
}
