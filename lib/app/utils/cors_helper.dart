import 'package:flutter/foundation.dart';

String fixUrl(String url) {
  // Kalau di web, pakai cors proxy
  if (kIsWeb) {
    return "https://corsproxy.io/?" + Uri.encodeComponent(url);
  }
  // Kalau di mobile, pakai url biasa
  return url;
}