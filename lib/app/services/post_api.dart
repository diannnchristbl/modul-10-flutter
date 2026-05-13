import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/post_model.dart';
import '../utils/api.dart';
import '../widgets/loading.dart';
import '../widgets/message/error_message.dart';
import '../widgets/message/internet_message.dart';

class PostApi extends SharedApi {
  // =====================
  // GET SEMUA POST
  // =====================
  Future<PostListModel> loadPostAPI() async {
    try {
      final url = fixEndpoint('posts');
      var data = await http.get(
        Uri.parse(url),
        headers: getMockHeader(),
      ).timeout(const Duration(seconds: 10));

      if (data.statusCode == 200) {
        var jsonData = json.decode(data.body);
        return PostListModel.fromJson({"status": 200, "items": jsonData is List ? jsonData : []});
      } else {
        return PostListModel.fromJson({"status": data.statusCode, "items": []});
      }
    } on Exception catch (e) {
      print("ERROR LOAD POST: $e");
      return PostListModel.fromJson({"status": 404, "items": []});
    }
  }

  // =====================
  // TAMBAH POST
  // =====================
  Future<PostModel?> addPostAPI(String title, String content) async {
    try {
      showLoading();
      final url = fixEndpoint('posts');
      var data = await http.post(
        Uri.parse(url),
        headers: getMockHeader(),
        body: json.encode({
          'title': title,
          'content': content,
          'slug': title.toLowerCase().replaceAll(' ', '-'),
          'status': "1",
        }),
      ).timeout(const Duration(seconds: 10));

      stopLoading();
      var jsonData = json.decode(data.body);
      if (data.statusCode == 201 || data.statusCode == 200) {
        jsonData['status'] = "200";
        return PostModel.fromJson(jsonData);
      }
      return PostModel.fromJson({"status": data.statusCode.toString()});
    } on Exception catch (e) {
      stopLoading();
      showInternetMessage("Gagal terhubung ke server");
      return PostModel.fromJson({"status": "404"});
    }
  }

  // =====================
  // EDIT POST
  // =====================
  Future<PostModel?> editPostAPI(String title, String content, String id) async {
    try {
      showLoading();
      final url = fixEndpoint('posts/$id');
      var data = await http.put(
        Uri.parse(url),
        headers: getMockHeader(),
        body: json.encode({
          'title': title,
          'content': content,
          'slug': title.toLowerCase().replaceAll(' ', '-'),
          'status': "1",
        }),
      ).timeout(const Duration(seconds: 10));

      stopLoading();
      var jsonData = json.decode(data.body);
      if (data.statusCode == 200) {
        jsonData['status'] = "200";
        return PostModel.fromJson(jsonData);
      }
      return PostModel.fromJson({"status": data.statusCode.toString()});
    } on Exception catch (e) {
      stopLoading();
      return PostModel.fromJson({"status": "404"});
    }
  }

  // =====================
  // HAPUS POST (FIXED)
  // =====================
  Future<PostModel?> deletePostAPI(String id) async {
    try {
      // VALIDASI: Jangan tembak jika ID null atau kosong
      if (id == "null" || id.isEmpty || id == "0") {
        print("ABORT DELETE: ID is null or empty");
        return null;
      }

      final url = fixEndpoint('posts/$id');
      print("URL DELETE POST: $url");

      var data = await http.delete(
        Uri.parse(url),
        headers: getMockHeader(),
      ).timeout(const Duration(seconds: 10));

      print("DELETE STATUS: ${data.statusCode}");

      if (data.statusCode == 200 || data.statusCode == 204) {
        return PostModel(id: 0, status: "200", title: "deleted");
      } else {
        showErrorMessage("Gagal menghapus: ${data.statusCode}");
        return PostModel.fromJson({"status": data.statusCode.toString()});
      }
    } on Exception catch (e) {
      print("ERROR DELETE: $e");
      showInternetMessage("Masalah koneksi");
      return PostModel.fromJson({"status": "404"});
    }
  }
}