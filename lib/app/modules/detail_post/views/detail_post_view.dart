import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/app_color.dart';
import '../../../widgets/custom_input.dart';
import '../controllers/detail_post_controller.dart';

class DetailPostView extends GetView<DetailPostController> {
  const DetailPostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detail Post',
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
        // ===== TOMBOL EDIT DI APPBAR =====
        actions: [
          TextButton.icon(
            onPressed: () {
              Get.toNamed(
                Routes.EDIT_POST,
                arguments: {
                  "id": controller.postId,
                  "title": controller.titleC.text,
                  "content": controller.contentC.text,
                },
              );
            },
            icon: Icon(Icons.edit_outlined, size: 16, color: AppColor.primary),
            label: Text(
              'Edit',
              style: TextStyle(
                color: AppColor.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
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
      backgroundColor: Colors.white,
      body: ListView(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.all(20),
        children: [
          SizedBox(height: 8),

          // ===== BADGE ID POST =====
          Container(
            margin: EdgeInsets.only(bottom: 20),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.primaryExtraSoft,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "ID: ${controller.postId ?? '-'}",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== INPUT JUDUL (READ ONLY) =====
          CustomInput(
            controller: controller.titleC,
            label: 'Judul Post',
            hint: 'Judul post',
            disabled: true,
          ),

          // ===== INPUT KONTEN (READ ONLY) =====
          CustomInput(
            controller: controller.contentC,
            label: 'Konten Post',
            hint: 'Konten post',
            disabled: true,
          ),

          SizedBox(height: 32),

          // ===== TOMBOL HAPUS =====
          Obx(
            () => SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (controller.isLoading.isFalse) {
                    controller.deletePost();
                  }
                },
                icon: Icon(Icons.delete_outline, size: 18),
                label: Text(
                  controller.isLoading.isFalse ? 'Hapus Post' : 'Loading...',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                  backgroundColor: AppColor.error,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 12),

          // ===== TOMBOL KEMBALI =====
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Get.back(),
              child: Text(
                'Kembali',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColor.secondarySoft,
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: AppColor.secondaryExtraSoft),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}