import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../../data/user_model.dart';
import '../../../../../routes/app_pages.dart';
import '../../../../../services/auth_api.dart';


class StartController extends GetxController {
  UserModel? userModel;
  final box = GetStorage();
  bool startScreen = false;

  autoLogin() async {
    startScreen = false;
    update();

    if (box.hasData("token") == true) {
      userModel = await AuthApi().checkTokenApi(box.read("token"));

      if (userModel!.status == 200) {
        // Token valid → langsung ke HOME
        Get.offAndToNamed(Routes.HOME);
      } else if (userModel!.status == 404) {
        // Tidak ada internet
        startScreen = true;
        update();
      } else if (userModel!.status == 401) {
        // Token expired → hapus token → ke LOGIN
        box.remove("token");
        box.remove("id");
        Get.offAndToNamed(Routes.LOGIN);
      } else {
        // Error lainnya → ke LOGIN
        box.remove("token");
        box.remove("id");
        Get.offAndToNamed(Routes.LOGIN);
      }
    } else {
      // Belum pernah login → ke LOGIN
      Get.offAndToNamed(Routes.LOGIN);
    }
  }
}