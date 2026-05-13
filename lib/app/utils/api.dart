import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';

class SharedApi {
  String mockApiUrl = "https://6a029d710d92f63dd253d24a.mockapi.io/api/v1/";

  String fixEndpoint(String endpoint) {
    String url = mockApiUrl + endpoint;

    if (kIsWeb) {
      return "https://corsproxy.io/?${Uri.encodeComponent(url)}";
    }

    return url;
  }

  Map<String, String> getToken() {
    final box = GetStorage();
    String? token = box.read("token");

    return {
      "Authorization": "Bearer ${token ?? 'BadToken'}",
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
  }

  Map<String, String> getMockHeader() => getHeader();

  Map<String, String> getHeader() {
    return {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
  }
}