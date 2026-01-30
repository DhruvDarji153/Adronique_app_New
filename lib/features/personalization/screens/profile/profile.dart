import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/features/personalization/screens/address/address.dart';
import 'package:my_app/features/personalization/screens/profile/widgets/profile_primary_header.dart';
import 'package:my_app/features/personalization/screens/profile/widgets/settings_menu_tile.dart';
import 'package:my_app/features/personalization/screens/profile/widgets/user_profile_tile.dart';
import 'package:my_app/features/shop/screens/cart/cart.dart';
import 'package:my_app/features/shop/screens/order/order.dart';
import 'package:my_app/utils/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            UProfilePrimaryHeader(),

            Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
              child: Column(
                children: [
                  /// User Profile Details
                  UserProfileTile(),
                  SizedBox(height: USizes.spaceBtwItems),

                  /// Section heading
                  USectionHeading(
                    title: 'Account Setting',
                    showActionButton: false,
                  ),

                  /// Setting Menu
                  SettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: 'My Addresses',
                    subtitle: 'Set shopping delivery addresses',
                    onTap: () => Get.to(() => AddressScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: 'My Cart',
                    subtitle: 'Add, remove products and move to checkout',
                    onTap: () => Get.to(() => CartScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: 'My Orders',
                    subtitle: 'In-progress and Complete Orders',
                    onTap: () => Get.to(() => OrderScreen()),
                  ),
                  SizedBox(height: USizes.spaceBtwSections),

                  /// Logout
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: AuthenticationRepository.instance.logout,
                      child: Text('Logout'),
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
