import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/button/elevated_button.dart';
import 'package:my_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:my_app/features/shop/screens/checkout/checkout.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      /// Appbar
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineMedium),
      ),

      /// Body
      body: Padding(
        padding: UPadding.screenPadding,
        child: UCartItems(),
      ),

      /// Bottom Navigation
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(USizes.defaultSpace),
        child: UElevatedButton(onPressed: () => Get.to(() => CheckoutScreen()), child: Text('Checkout \$800')),
      ),
    );
  }
}


