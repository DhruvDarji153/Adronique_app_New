import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/custom_shapes/rounded_container.dart';
import 'package:my_app/features/shop/controllers/cart/cart_controller.dart';
import 'package:my_app/features/shop/controllers/order/order_controller.dart';
import 'package:my_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:my_app/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:my_app/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:my_app/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/constants/texts.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';
import 'package:my_app/utils/helpers/pricing_calculator.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

import '../../../../common/widgets/button/elevated_button.dart';
import '../../../../common/widgets/textfields/promo_code.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    double subTotal = cartController.totalCartPrice.value;
    double totalPrice = UPricingCalculator.calculateTotalPrice(subTotal, 'USA');
    final dark = UHelperFunctions.isDarkMode(context);
    final orderController = Get.put(OrderController());
    return Scaffold(
      /// appbar heading
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      /// Body
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              /// Items
              UCartItems(showAddRemoveButtons: false),
              SizedBox(height: USizes.spaceBtwSections),

              /// Promocode
              UPromoCodeField(),
              SizedBox(height: USizes.spaceBtwSections),

              /// Billing Section
              URoundedContainer(
                showBorder: true,
                padding: EdgeInsets.all(USizes.md),
                backgroundColor: Colors.transparent,
                child: Column(
                  children: [
                    /// Amount
                    UBillingAmountSection(),
                    SizedBox(height: USizes.spaceBtwItems),

                    /// Payment
                    UBillingPaymentSection(),

                    SizedBox(height: USizes.spaceBtwItems),
                    UBillingAddressSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(USizes.defaultSpace),
        child: UElevatedButton(
          onPressed: subTotal > 0
              ? () => orderController.processOrder(totalPrice)
              : () => USnackBarHelpers.errorSnackBar(
                  title: 'Empty Cart',
                  message: 'Add items in cart',
                ),
          child: Text('Checkout ${UTexts.currency}$totalPrice'),
        ),
      ),
    );
  }
}
