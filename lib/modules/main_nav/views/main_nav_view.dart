



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie_test/app/utils/app_colors.dart';
import 'package:hommie_test/modules/home/views/home_view.dart';
import 'package:hommie_test/modules/main_nav/controllers/nav_controller.dart';
import 'package:hommie_test/modules/messages/views/messages_view.dart';
import 'package:hommie_test/modules/post_ad/views/post_ad_view.dart';

class MainNavView extends StatelessWidget {
  const MainNavView({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavController>();

    final pages = const [
      HomeView(),
      MessagesView(),
      FavoriteView(),
      PostAdView(),
      ProfileView(),
    ];

    return Obx(() {
      return Scaffold(
        body: pages[nav.currentIndex.value],
    
        bottomNavigationBar: BottomNavigationBar(
              backgroundColor: AppColors.primary,
          currentIndex: nav.currentIndex.value,
          onTap: nav.changeTab,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home,color: AppColors.backgroundLight,), label: "Home"
            
            ),
            BottomNavigationBarItem(icon: Icon(Icons.message,color: AppColors.backgroundLight), label: "Messages"),
            BottomNavigationBarItem(icon: Icon(Icons.favorite,color: AppColors.backgroundLight), label: "Favorite"),
            BottomNavigationBarItem(icon: Icon(Icons.post_add,color: AppColors.backgroundLight), label: "PostAd"),
            BottomNavigationBarItem(icon: Icon(Icons.person,color: AppColors.backgroundLight), label: "Profile"),
          ],
        ),
      );
    });
  }
}