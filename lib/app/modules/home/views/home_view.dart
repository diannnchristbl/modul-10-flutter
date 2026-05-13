import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/app_color.dart';
import '../../../widgets/auto_load.dart';
import '../../../widgets/no_data.dart';
import '../../../widgets/no_network.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AutoLoad(
      onInit: () async => await controller.loadPost(),
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.white,
        body: GetBuilder<HomeController>(
          builder: (controller) {
            // Cek Loading (isLoaded tetap .obs jadi pakai .value)
            if (controller.isLoaded.value == false) {
              return Center(child: CircularProgressIndicator(color: AppColor.primary));
            }

            // Cek Network
            if (controller.homeScreen.value == true) {
              return NoNetwork(onInit: controller.loadPost);
            }

            return _buildHome(context, controller);
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColor.primary,
          onPressed: () => Get.toNamed(Routes.ADD_POST),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildHome(BuildContext context, HomeController controller) {
    return RefreshIndicator(
      onRefresh: () => controller.loadPost(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 48),
        children: [
          const SizedBox(height: 16),
          _buildHeader(controller),
          const SizedBox(height: 20),
          _buildCardInfo(controller),
          const SizedBox(height: 20),
          _buildTitleSection(),
          const SizedBox(height: 8),
          _buildPostList(controller),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildHeader(HomeController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ClipOval(
              child: Container(
                width: 46, height: 46, color: AppColor.primaryExtraSoft,
                child: Image.network(
                  "https://ui-avatars.com/api/?name=${controller.box.read('name') ?? 'User'}",
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Icon(Icons.person, color: AppColor.primary),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Selamat datang kembali", style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text(controller.box.read('name') ?? 'User', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              ],
            ),
          ],
        ),
        IconButton(onPressed: () => controller.logout(), icon: const Icon(Icons.logout, color: Colors.red)),
      ],
    );
  }

  Widget _buildCardInfo(HomeController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(controller.box.read('email') ?? '', style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 16),
          Container(
            width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(color: AppColor.primarySoft, borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: [
                const Text("Jumlah Post", style: TextStyle(fontSize: 12, color: Colors.white)),
                Text("${controller.posts?.items?.length ?? 0}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("List Post Terbaru", style: TextStyle(fontWeight: FontWeight.bold)),
        TextButton(onPressed: () => Get.toNamed(Routes.ALL_POST), child: const Text("Tampilkan semua")),
      ],
    );
  }

  Widget _buildPostList(HomeController controller) {
    final items = controller.posts?.items;
    if (items == null || items.isEmpty) return NoData();

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _buildPostItem(items[index]),
    );
  }

  Widget _buildPostItem(PostModel postData) {
    return InkWell(
      onTap: () => controller.goToDetail(postData),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColor.primaryExtraSoft),
        ),
        child: Row(
          children: [
            const Icon(Icons.article_outlined, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(postData.title ?? "-", style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(postData.content ?? "-", maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}