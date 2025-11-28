import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management_offline_online/controllers/admin_controller.dart';
import 'package:library_management_offline_online/core/constants/app_colors_file.dart';
import 'package:nb_utils/nb_utils.dart';

class AllBooksScreen extends StatelessWidget {
  AllBooksScreen({super.key});

  final admin = Get.find<AdminBookController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Books"), centerTitle: true),

      body: Obx(() {
        if (admin.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (admin.filteredBooks.isEmpty) {
          return const Center(child: Text("No Books Found", style: TextStyle(fontSize: 18)));
        }

        return Column(
          children: [
            // SEARCH BOX
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: admin.searchCtrl,
                onChanged: admin.applySearch,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: "Search books...",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            HorizontalList(
              spacing: 16,
              itemCount: admin.filteredBooks.length,
              itemBuilder: (context, index) {
                final book = admin.filteredBooks[index];

                return Container(
                  width: 160,
                  height: 320,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // COVER IMAGE + TAG
                      ClipRRect(
                        
                        borderRadius: BorderRadius.circular(6),
                        child: AspectRatio(
                          
                          aspectRatio: 4/6,
                          child: Image.network(
                            book['cover_image'],
                          
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // LEFT SIDE: BOOK NAME + AUTHOR
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // BOOK NAME
                                Text(
                                  book['name'] ?? "",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),

                                const SizedBox(height: 4),

                                // AUTHOR
                                Text(
                                  book['author'] ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            padding: EdgeInsets.only(left: 23),
                            icon: const Icon(Icons.more_vert, size: 27, color: AppColors.black),
                            onSelected: (value) {
                              final id = book["id"];

                              if (id == null) {
                                debugPrint(" ERROR: Book ID is NULL");
                                return;
                              }

                              if (value == "delete") {
                                admin.deleteBook(id);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "delete",
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, color: Colors.red),
                                    SizedBox(width: 10),
                                    Text("Delete Book"),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      }),
    );
  }
}
