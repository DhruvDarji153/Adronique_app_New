import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/button/elevated_button.dart';
import 'package:my_app/common/widgets/icons/circular_icon.dart';
import 'package:my_app/common/widgets/loaders/animation_loader.dart';
import 'package:my_app/features/shop/controllers/cart/cart_controller.dart';
import 'package:my_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:my_app/features/shop/screens/checkout/checkout.dart';
import 'package:my_app/utils/constants/images.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    final dark = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      /// Appbar
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineMedium),
        actions: [UCircularIcon(icon: Iconsax.box_remove, onPressed: () => controller.clearCart())],
      ),

      /// Body
      body: Obx(
        () {

          final emptyWidget = UAnimationLoader(text: 'Cart is Empty',
            animation: UImages.cartEmptyAnimation,
            showActionButton: true,
            actionText: "Let's Fill it",
            onActionPressed: Get.back,
          );

          if(controller.cartItems.isEmpty){
            return emptyWidget;
          }
          return SingleChildScrollView(
            child: Padding(
              padding: UPadding.screenPadding,
              child: UCartItems(),
            ),
          );
        }
      ),

      /// Bottom Navigation
      bottomNavigationBar: Obx(
          () {

            if(controller.cartItems.isEmpty) return SizedBox();
            return Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
              child: UElevatedButton(onPressed: () => Get.to(() => CheckoutScreen()), child: Text('Checkout \$${controller.totalCartPrice.value.toStringAsFixed(2)}')),
            );
          }
      ),
    );
  }
}


