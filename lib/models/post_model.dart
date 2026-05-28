// Model class for Post
class PostModel {
  int id;
  String title;
  String body;

// Constructor
  PostModel({
    required this.id,
    required this.title,
    required this.body
  });

  //membuat fakroty method untuk membuat objek PostModel dari JSON
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      //mengambil data dari JSON dan menginisialisasi objek PostModel
      id: json['id'],
      title: json['title'],
      body: json['body']
    );
  }
}