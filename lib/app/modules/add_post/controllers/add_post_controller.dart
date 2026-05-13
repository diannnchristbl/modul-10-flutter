import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../services/post_api.dart';

class AddPostController extends GetxController {
  PostModel? postModel;
  RxBool isLoading = false.obs;

  TextEditingController titleC = TextEditingController();
  TextEditingController contentC = TextEditingController();

  @override
  void onClose() {
    titleC.dispose();
    contentC.dispose();
    super.onClose();
  }

 Future addPost() async {
  if (titleC.text.isEmpty || contentC.text.isEmpty) {
    print("FIELD KOSONG, RETURN");
    return;
  }

  print("MULAI ADD POST");
  isLoading.value = true;
  update();

  postModel = await PostApi().addPostAPI(titleC.text, contentC.text);
  
  print("SELESAI ADD POST: $postModel");
  isLoading.value = false;
  update();

  if (postModel != null) {
    print("NAVIGASI KE HOME");
    Get.offAndToNamed(Routes.HOME);
  } else {
    print("POST MODEL NULL");
  }
}
}