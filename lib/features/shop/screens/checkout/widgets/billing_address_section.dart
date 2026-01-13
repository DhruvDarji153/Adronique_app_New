import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/constants/sizes.dart';

class UBillingAddressSection extends StatelessWidget {
  const UBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Billing Address
        USectionHeading(title: 'Billing Address', buttonTitle: 'Change', onPressed: (){}),
        Text('Unknown Pro',style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: USizes.spaceBtwItems / 2),

        Row(
          children: [
            Icon(Icons.phone, size: USizes.iconSm, color: UColors.darkerGrey),
            SizedBox(width: USizes.spaceBtwItems),
            Text('+11 1234567890'),
          ],
        ),
        SizedBox(height: USizes.spaceBtwItems / 2),
        Row(
          children: [
            Icon(Icons.location_history, size: USizes.iconSm, color: UColors.darkerGrey),
            SizedBox(width: USizes.spaceBtwItems),
            Expanded(child: Text('xyz, abc, ny', softWrap: true)),
          ],
        ),
      ],
    );
  }
}
