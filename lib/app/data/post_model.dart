class PostModel {
  final int? id;
  final String? title;
  final String? content;
  final String? slug;
  final String? status; // Diubah ke String agar cocok dengan data dari MockAPI

  PostModel({
    this.id,
    this.title,
    this.content,
    this.slug,
    this.status,
  });

  factory PostModel.fromJson(Map<String, dynamic> jsonData) {
    return PostModel(
      // PERBAIKAN: Mengonversi String "1" menjadi int 1 agar tidak error
      id: jsonData['id'] is int
          ? jsonData['id']
          : int.tryParse(jsonData['id'].toString()),
      title: jsonData['title']?.toString(),
      content: jsonData['content']?.toString(),
      slug: jsonData['slug']?.toString(),
      status: jsonData['status']?.toString(),
    );
  }
}

class PostListModel {
  final int? status;
  final List<PostModel>? items;

  PostListModel({this.status, this.items});

  factory PostListModel.fromJson(Map<String, dynamic> jsonData) {
    return PostListModel(
      status: jsonData['status'] is int 
          ? jsonData['status'] 
          : int.tryParse(jsonData['status'].toString()),
      // PERBAIKAN: Menangani jika items null atau kosong agar tidak crash
      items: jsonData['items'] != null
          ? List<PostModel>.from(
              jsonData['items'].map((data) => PostModel.fromJson(data)))
          : [],
    );
  }
}