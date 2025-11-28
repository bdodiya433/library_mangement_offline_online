class BookModel {
  final int id;
  final String name;
  final String author;
  final String publisher;
  final String? description;
  final String? category;
  final String? image;      // cover_image
  final String pdfPath;     // pdf_file

  BookModel({
    required this.id,
    required this.name,
    required this.author,
    required this.publisher,
    this.description,
    this.category,
    this.image,
    required this.pdfPath,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json["id"],
      name: json["name"],
      author: json["author"],
      publisher: json["publisher"],
      description: json["description"],
      category: json["category"],

      // backend returns "cover_image"
      image: json["cover_image"] ?? json["image"],

      // backend returns "pdf_file"
      pdfPath: json["pdf_file"] ?? json["pdf_path"],
    );
  }
}
