class PhotoModel {
  final String id;
  final String author;
  final String url;
  final String downloadUrl;

  PhotoModel({
    required this.id,
    required this.author,
    required this.url,
    required this.downloadUrl,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'].toString(),
      author: json['author'],
      url: json['url'],
      downloadUrl: json['download_url'],
    );
  }
}
