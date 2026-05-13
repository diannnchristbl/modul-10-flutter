import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../services/post_api.dart';
import '../../../widgets/custom_alert_dialog.dart';

class DetailPostController extends GetxController {
  // Gunakan variabel terpisah agar lebih aman diakses
  String? postId;
  PostModel? postModel;
  RxBool isLoading = false.obs;

  TextEditingController titleC = TextEditingController();
  TextEditingController contentC = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Pastikan pengambilan arguments aman
    if (Get.arguments != null) {
      postId = Get.arguments["id"]?.toString();
      titleC.text = Get.arguments["title"] ?? "";
      contentC.text = Get.arguments["content"] ?? "";
    }
  }

  @override
  void onClose() {
    titleC.dispose();
    contentC.dispose();
    super.onClose();
  }

  // =====================
  // EDIT POST
  // =====================
  Future<void> editPost() async {
    if (postId == null || postId == "null" || postId == "") {
      Get.snackbar("Error", "ID Post tidak valid");
      return;
    }

    if (titleC.text.isEmpty || contentC.text.isEmpty) {
      Get.snackbar("Error", "Judul dan konten tidak boleh kosong");
      return;
    }

    isLoading.value = true;
    update();

    try {
      var result = await PostApi().editPostAPI(
        titleC.text,
        contentC.text,
        postId!,
      );

      if (result != null && result.status == "200") {
        Get.offAllNamed(Routes.HOME);
        Get.snackbar("Berhasil", "Post berhasil diperbarui");
      } else {
        Get.snackbar("Gagal", "Gagal memperbarui post");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  // =====================
  // DELETE POST
  // =====================
  Future<void> deletePost() async {
    if (postId == null || postId == "null") {
      Get.snackbar("Error", "ID Post tidak ditemukan");
      return;
    }

    CustomAlertDialog.showPresenceAlert(
      title: "Hapus Post",
      message: "Apakah anda yakin ingin menghapus post ini?",
      onCancel: () => Get.back(),
      onConfirm: () async {
        Get.back(); // tutup dialog
        isLoading.value = true;
        update();

        print("Menghapus ID: $postId");

        var result = await PostApi().deletePostAPI(postId!);

        isLoading.value = false;
        update();

        if (result != null && result.status == "200") {
          Get.offAllNamed(Routes.HOME);
          Get.snackbar("Berhasil", "Post telah dihapus");
        }
      },
    );
  }
}