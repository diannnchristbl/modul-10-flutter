import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../services/post_api.dart';

class EditPostController extends GetxController {
  // Ambil data argument dari halaman sebelumnya
  final Map<String, dynamic> argsData = Get.arguments;

  PostModel? postModel;
  RxBool isLoading = false.obs;

  TextEditingController titleC = TextEditingController();
  TextEditingController contentC = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Isi field dengan data yang sudah ada
    titleC.text = argsData["title"] ?? "";
    contentC.text = argsData["content"] ?? "";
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
    // Validasi input kosong
    if (titleC.text.isEmpty || contentC.text.isEmpty) {
      return;
    }

    isLoading.value = true;
    update();

    postModel = await PostApi().editPostAPI(
      titleC.text,
      contentC.text,
      argsData["id"],
    );

    isLoading.value = false;
    update();

    if (postModel!.status == 200) {
      update();
      Get.offAndToNamed(Routes.HOME);
    } else if (postModel!.status == 404) {
      update();
    }
  }
}