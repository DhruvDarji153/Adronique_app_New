import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';

class UBillingAmountSection extends StatelessWidget {
  const UBillingAmountSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Subtotal
        Row(
          children: [
            Expanded(child: Text('Subtotal', style: Theme.of(context).textTheme.bodyMedium)),
            Text('\$340', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Shipping Charge
        Row(
          children: [
            Expanded(child: Text('Shipping Charge', style: Theme.of(context).textTheme.bodyMedium)),
            Text('\$40', style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Tax
        Row(
          children: [
            Expanded(child: Text('Tax', style: Theme.of(context).textTheme.bodyMedium)),
            Text('\$5', style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),

        /// Total
        Row(
          children: [
            Expanded(child: Text('Total', style: Theme.of(context).textTheme.bodyMedium)),
            Text('\$385', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}
