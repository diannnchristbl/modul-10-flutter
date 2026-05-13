import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/post_model.dart';
import '../../../services/post_api.dart';
import '../../../widgets/loading.dart';

class AllPostController extends GetxController {
  PostListModel? posts;
  final box = GetStorage();
  bool homeScreen = false;

  loadPost() async {
    homeScreen = false;
    update();
    showLoading();

    posts = await PostApi().loadPostAPI();
    update();
    stopLoading();

    if (posts?.status == 200) {
      // sukses
    } else if (posts!.status == 204) {
      print("Empty");
    } else if (posts!.status == 404) {
      homeScreen = true;
      update();
    } else if (posts!.status == 401) {
      // unauthorized
    } else {
      print("something wrong");
    }
  }
}