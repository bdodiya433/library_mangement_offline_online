class AdminBookModel {
  int? id;
  String? name;
  String? author;
  String? publisher;
  String? description;
  String? category;
  String? coverImage;      // stored image path
  String? pdfPath;    // stored pdf path

  AdminBookModel({
    this.id,
    this.name,
    this.author,
    this.publisher,
    this.description,
    this.category,
    this.coverImage,
    this.pdfPath,
  });

  // Convert JSON → Model
  factory AdminBookModel.fromJson(Map<String, dynamic> json) {
    return AdminBookModel(
      id: json["id"],
      name: json["name"],
      author: json["author"],
      publisher: json["publisher"],
      description: json["description"],
      category: json["category"],
      coverImage: json["image"],
      pdfPath: json["pdf_path"],
    );
  }

  // Convert Model → JSON (Useful in update)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "author": author,
      "publisher": publisher,
      "description": description,
      "category": category,
      "image": coverImage,
      "pdf_path": pdfPath,
    };
  }
}
