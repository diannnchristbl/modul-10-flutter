import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/widgets/auto_load.dart';
import 'package:flutter_crud_api/app/widgets/no_network.dart';
import 'package:get/get.dart';
import '../controllers/start_controller.dart';

class StartView extends GetView<StartController> {
  const StartView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StartController>(
      builder: (controller) => AutoLoad(
        onInit: () async {
          await Future.delayed(const Duration(seconds: 3));
          await controller.autoLogin();
        },
        child: Scaffold(
          body: GetBuilder<StartController>(
            builder: (controller) => controller.startScreen == false
                ? Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    width: double.infinity,
                    height: double.infinity,
                    child: Stack(
                      children: [
                        // Decorative circles
                        Positioned(
                          top: -60,
                          right: -60,
                          child: Container(
                            width: 220,
                            height: 220,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.04),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 80,
                          left: -80,
                          child: Container(
                            width: 280,
                            height: 280,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF4ECDC4).withOpacity(0.07),
                            ),
                          ),
                        ),
                        // Main content
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Spacer(),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                  width: 1.5,
                                ),
                              ),
                              child: const Icon(
                                Icons.article_rounded,
                                size: 40,
                                color: Color(0xFF4ECDC4),
                              ),
                            ),
                            const SizedBox(height: 28),
                            const Text(
                              "POST APP",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 6,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Belajar Bersama",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.6),
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Building the Nation Through Education",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.4),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const Spacer(),
                            // Loading dots
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(3, (i) => Container(
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: i == 0
                                      ? const Color(0xFF4ECDC4)
                                      : Colors.white.withOpacity(0.3),
                                ),
                              )),
                            ),
                            const SizedBox(height: 40),
                            Text(
                              "Hummasoft · V1",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.3),
                                fontSize: 11,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 36),
                          ],
                        ),
                      ],
                    ),
                  )
                : NoNetwork(onInit: controller.autoLogin),
          ),
        ),
      ),
    );
  }
}