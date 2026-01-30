import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/features/personalization/screens/profile/profile.dart';
import 'package:my_app/features/shop/screens/home/home.dart';
import 'package:my_app/features/shop/screens/store/store.dart';
import 'package:my_app/features/shop/screens/wishlist/wishlist.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';
import 'package:my_app/vendor/screens/vendor_home_screen.dart';

import 'Admin/screens/admin_dashboard_screen.dart';
import 'Admin/screens/admin_home_screen.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    bool dark = UHelperFunctions.isDarkMode(context);
    int selectedIndex = 0;
    return Scaffold(
      body: Obx(() => controller.screen[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          elevation: 0,
          backgroundColor: dark ? UColors.dark : UColors.light,
          indicatorColor: dark
              ? UColors.light.withValues(alpha: 0.1)
              : UColors.dark.withValues(alpha: 0.1),
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) {
            controller.selectedIndex.value = index;
          },
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.heart), label: 'Wishlist'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
            ///NavigationDestination(icon: Icon(Iconsax.setting_2), label: 'Admin'),
         ///   NavigationDestination(icon: Icon(Iconsax.briefcase), label: 'Vendor'),
          ],
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  static NavigationController get instance => Get.find();
  RxInt selectedIndex = 0.obs;

  List<Widget> screen = [
    HomeScreen(),
    WishlistScreen(),
    StoreScreen(),
    ProfileScreen(),
    ///AdminHomeScreen(),
   /// VendorHomeScreen(),
  ];
}
