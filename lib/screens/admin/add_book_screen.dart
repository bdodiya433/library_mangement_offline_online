import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management_offline_online/controllers/admin_controller.dart';
import 'package:library_management_offline_online/core/constants/app_colors_file.dart';


class AddBookScreen extends StatelessWidget {
  AddBookScreen({super.key});

  final admin = Get.find<AdminBookController>();

  Widget inputBox(String label, TextEditingController ctrl, IconData icon) {
    return TextField(
      controller: ctrl,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Book"), backgroundColor: AppColors.primaryColor),

      body: Obx(() {
        return admin.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    inputBox("Book Name", admin.nameCtrl, Icons.book),
                    const SizedBox(height: 12),

                    inputBox("Author", admin.authorCtrl, Icons.person),
                    const SizedBox(height: 12),

                    inputBox("Publisher", admin.publisherCtrl, Icons.print),
                    const SizedBox(height: 12),

                    inputBox("Description", admin.descCtrl, Icons.description),
                    const SizedBox(height: 12),

                    // CATEGORY
                    TextField(
                      controller: admin.categoryCtrl,
                      decoration: InputDecoration(
                        labelText: "Category",
                        prefixIcon: const Icon(Icons.category),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // IMAGE PICK
                    InkWell(
                      onTap: admin.pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.image),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                admin.selectedImage.value == null
                                    ? "Select Cover Image"
                                    : admin.selectedImage.value!.path.split('/').last,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // PDF PICK
                    InkWell(
                      onTap: admin.pickPdf,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.green),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.picture_as_pdf),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                admin.selectedPdf.value == null
                                    ? "Select PDF File"
                                    : admin.selectedPdf.value!.path.split('/').last,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ADD BOOK BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: admin.addBook,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700),
                        child: const Text(
                          "ADD BOOK",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
      }),
    );
  }
}
