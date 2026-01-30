import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app/features/shop/controllers/cart/cart_controller.dart';
import 'package:my_app/utils/constants/texts.dart';
import 'package:my_app/utils/helpers/pricing_calculator.dart';

import '../../../../../utils/constants/sizes.dart';

class UBillingAmountSection extends StatelessWidget {
  const UBillingAmountSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final subTotal = cartController.totalCartPrice.value;
    return Column(
      children: [
        /// Subtotal
        Row(
          children: [
            Expanded(child: Text('Subtotal', style: Theme.of(context).textTheme.bodyMedium)),
            Text('${UTexts.currency}$subTotal', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Shipping Charge
        Row(
          children: [
            Expanded(child: Text('Shipping Charge', style: Theme.of(context).textTheme.bodyMedium)),
            Text('${UTexts.currency}${UPricingCalculator.calculateShippingCost(subTotal, 'USA')}', style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Tax
        Row(
          children: [
            Expanded(child: Text('Tax', style: Theme.of(context).textTheme.bodyMedium)),
            Text('${UTexts.currency}${UPricingCalculator.calculateTax(subTotal, 'USA')}', style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Total
        Row(
          children: [
            Expanded(child: Text('Total', style: Theme.of(context).textTheme.bodyMedium)),
            Text('${UTexts.currency}${UPricingCalculator.calculateTotalPrice(subTotal, 'USA')}', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}
