import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/app_color.dart';
import '../../../widgets/auto_load.dart';
import '../../../widgets/no_data.dart';
import '../../../widgets/no_network.dart';
import '../controllers/all_post_controller.dart';

class AllPostView extends GetView<AllPostController> {
  const AllPostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllPostController>(
      builder: (controller) => AutoLoad(
        onInit: () async {
          await controller.loadPost();
        },
        child: Scaffold(
          // ===== APP BAR =====
          appBar: AppBar(
            title: Text(
              'Semua Post',
              style: TextStyle(
                color: AppColor.secondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_back,
                color: AppColor.secondary,
              ),
            ),
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Container(
                width: double.infinity,
                height: 1,
                color: AppColor.secondaryExtraSoft,
              ),
            ),
          ),

          // ===== BODY =====
          body: GetBuilder<AllPostController>(
            builder: (controller) {
              // Tidak ada internet
              if (controller.homeScreen == true) {
                return NoNetwork(onInit: controller.loadPost);
              }

              // Data belum load
              if (controller.posts == null) {
                return Center(child: CircularProgressIndicator());
              }

              // Data berhasil dimuat
              if (controller.posts!.status == 200) {
                return ListView.separated(
                  itemCount: controller.posts!.items!.length,
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.all(16),
                  separatorBuilder: (context, index) => SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    var postData = controller.posts!.items![index];
                    return _buildPostItem(context, postData);
                  },
                );
              }

              // Data kosong
              return NoData();
            },
          ),
        ),
      ),
    );
  }

  // ===== WIDGET ITEM POST =====
  Widget _buildPostItem(BuildContext context, PostModel postData) {
    return InkWell(
      onTap: () {
        Get.toNamed(
          Routes.DETAIL_POST,
          arguments: {
            "id": "${postData.id}",
            "title": "${postData.title}",
            "content": "${postData.content}",
          },
        );
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            width: 1,
            color: AppColor.primaryExtraSoft,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.08),
              spreadRadius: 1,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColor.primaryExtraSoft,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.article_outlined,
                color: AppColor.primary,
                size: 22,
              ),
            ),
            SizedBox(width: 12),
            // Konten
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    postData.title ?? "-",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: AppColor.secondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    postData.content ?? "-",
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColor.secondarySoft,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8),
            // Arrow
            Icon(
              Icons.chevron_right,
              color: AppColor.secondarySoft,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}