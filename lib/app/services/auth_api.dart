import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/user_model.dart';
import '../utils/api.dart';
import '../widgets/loading.dart';
import '../widgets/message/error_message.dart';
import '../widgets/message/internet_message.dart';

class AuthApi extends SharedApi {
  // =====================
  // LOGIN
  // =====================
  Future<UserModel?> loginAPI(String email, String password) async {
    try {
      showLoading();

      final url = fixEndpoint('users');
      print("URL LOGIN: $url");

      // Ambil semua users, cari yang cocok
      var data = await http.get(
        Uri.parse(url),
        headers: getHeader(),
      ).timeout(const Duration(seconds: 10));

      stopLoading();
      print("STATUS LOGIN: ${data.statusCode}");

      if (data.statusCode == 200) {
        List<dynamic> users = json.decode(data.body);

        // Cari user dengan email & password yang cocok
        var user = users.firstWhere(
          (u) => u['email'] == email && u['password'] == password,
          orElse: () => null,
        );

        if (user != null) {
          return UserModel.fromJson({
            "status": 200,
            "name": user['name'],
            "email": user['email'],
            "access_token": user['token'],
            "token_type": "bearer",
          });
        } else {
          showErrorMessage("Email atau password salah");
          return UserModel.fromJson({"status": 401});
        }
      } else {
        showErrorMessage("Login Gagal");
        return UserModel.fromJson({"status": data.statusCode});
      }
    } on Exception catch (e) {
      stopLoading();
      print("ERROR LOGIN: $e");
      showInternetMessage("Gagal terhubung ke server");
      return UserModel.fromJson({"status": 404});
    }
  }

  // =====================
  // CEK TOKEN
  // =====================
  Future<UserModel?> checkTokenApi(String token) async {
    try {
      final url = fixEndpoint('users');
      print("URL CEK TOKEN: $url");

      showLoading();

      var data = await http.get(
        Uri.parse(url),
        headers: getHeader(),
      ).timeout(const Duration(seconds: 10));

      stopLoading();

      if (data.statusCode == 200) {
        List<dynamic> users = json.decode(data.body);

        var user = users.firstWhere(
          (u) => u['token'] == token,
          orElse: () => null,
        );

        if (user != null) {
          return UserModel.fromJson({
            "status": 200,
            "name": user['name'],
            "email": user['email'],
            "access_token": token,
            "token_type": "bearer",
          });
        } else {
          return UserModel.fromJson({"status": 401});
        }
      } else {
        return UserModel.fromJson({"status": data.statusCode});
      }
    } on Exception catch (e) {
      stopLoading();
      print("ERROR CEK TOKEN: $e");
      showInternetMessage("Periksa koneksi internet anda");
      return UserModel.fromJson({"status": 404});
    }
  }

  // =====================
  // REGISTER
  // =====================
  Future<UserModel?> registerAPI(
      String name, String email, String password) async {
    try {
      showLoading();

      // Cek dulu apakah email sudah terdaftar
      final urlGet = fixEndpoint('users');
      var cekData = await http.get(
        Uri.parse(urlGet),
        headers: getHeader(),
      ).timeout(const Duration(seconds: 10));

      if (cekData.statusCode == 200) {
        List<dynamic> users = json.decode(cekData.body);
        var existing = users.firstWhere(
          (u) => u['email'] == email,
          orElse: () => null,
        );

        if (existing != null) {
          stopLoading();
          showErrorMessage("Email sudah terdaftar");
          return UserModel.fromJson({"status": 422});
        }
      }

      // Buat token sederhana
      String token = "${email}_${DateTime.now().millisecondsSinceEpoch}";

      final url = fixEndpoint('users');
      print("URL REGISTER: $url");

      var data = await http.post(
        Uri.parse(url),
        headers: getHeader(),
        body: json.encode({
          'name': name,
          'email': email,
          'password': password,
          'token': token,
        }),
      ).timeout(const Duration(seconds: 10));

      stopLoading();
      print("STATUS REGISTER: ${data.statusCode}");
      print("BODY REGISTER: ${data.body}");

      if (data.statusCode == 201) {
        var jsonData = json.decode(data.body);
        return UserModel.fromJson({
          "status": 200,
          "name": jsonData['name'],
          "email": jsonData['email'],
          "access_token": jsonData['token'],
          "token_type": "bearer",
        });
      } else {
        showErrorMessage("Pendaftaran gagal");
        return UserModel.fromJson({"status": data.statusCode});
      }
    } on Exception catch (e) {
      stopLoading();
      print("ERROR REGISTER: $e");
      showInternetMessage("Gagal terhubung ke server");
      return UserModel.fromJson({"status": 404});
    }
  }
}