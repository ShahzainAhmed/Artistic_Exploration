import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          surfaceTintColor: AppColors.kBackgroundColor,
          backgroundColor: AppColors.kBackgroundColor,
          shadowColor: AppColors.kBackgroundColor,
          indicatorColor: AppColors.kBackgroundColor,
          height: 50.h,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) =>
              controller.selectedIndex.value = index,
          destinations: const [
            NavigationDestination(
              icon: Icon(Iconsax.home, color: AppColors.kBlackColor),
              selectedIcon: Icon(Iconsax.home_15, color: AppColors.kBlackColor),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.search_normal_1, color: AppColors.kBlackColor),
              label: 'Search',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.sms, color: AppColors.kBlackColor),
              label: 'Inbox',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.tag, color: AppColors.kBlackColor),
              label: 'Sell',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.user, color: AppColors.kBlackColor),
              label: 'Profile',
            )
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

// whenever setState({}) is called, it redraws everything
// that is why we are using GetX controller and stateless widget
class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
  ];
}
