import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/features/shop/controllers/cart/cart_controller.dart';
import 'package:my_app/features/shop/screens/cart/cart.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

import '../../../../utils/constants/colors.dart';

class UCartCounterIcon extends StatelessWidget {
  const UCartCounterIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool dark = UHelperFunctions.isDarkMode(context);
    final controller = Get.put(CartController());

    return Stack(
      children: [

        /// cart icon
        IconButton(
            onPressed: () => Get.to(() => CartScreen()),
            icon: const Icon(Iconsax.shopping_bag),
            color: dark ? UColors.dark : UColors.light),

        /// counter text
        Positioned(
          top: 6,
          right: 6,
          child: Container(
            height: 18,
            width: 18,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: dark ? UColors.light : UColors.dark,
              shape: BoxShape.circle,
            ),
            child: Obx(
    () => Text(
                  controller.noOfCartItems.value.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(fontSizeFactor: 0.8, color: dark ? UColors.dark : UColors.light)),
            ),
          ),
        ),
      ],
    );
  }
}
