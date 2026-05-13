import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../services/post_api.dart';
import '../../../widgets/custom_alert_dialog.dart';

class HomeController extends GetxController {
  PostListModel? posts; 
  final box = GetStorage();
  var homeScreen = false.obs;
  var isLoaded = false.obs; 

  @override
  void onInit() {
    super.onInit();
    loadPost();
  }

  Future<void> loadPost() async {
    try {
      isLoaded.value = false;
      update(); // Update UI untuk loading
      
      posts = await PostApi().loadPostAPI();
      
      if (posts?.status == 200) {
        homeScreen.value = false;
      } else {
        homeScreen.value = true;
      }
    } catch (e) {
      homeScreen.value = true;
    } finally {
      isLoaded.value = true;
      update(); // Update UI dengan data baru
    }
  }

  void goToDetail(PostModel item) {
    // Debugging: Cek apakah ID null sebelum pindah
    if (item.id == null || item.id.toString() == "" || item.id.toString() == "null") {
      Get.snackbar("Error", "Post ini tidak memiliki ID yang valid dan tidak bisa dimodifikasi.");
      return;
    }

    Get.toNamed(
      Routes.DETAIL_POST,
      arguments: {
        "id": item.id.toString(), 
        "title": item.title ?? "",
        "content": item.content ?? "",
      },
    );
  }

  void logout() {
    CustomAlertDialog.showPresenceAlert(
      title: "Logout",
      message: "Yakin ingin keluar?",
      onCancel: () => Get.back(),
      onConfirm: () async {
        Get.back();
        await box.erase(); 
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }
}