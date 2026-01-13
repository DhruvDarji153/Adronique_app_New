import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app/common/widgets/custom_shapes/rounded_container.dart';
import 'package:my_app/common/widgets/texts/product_price_text.dart';
import 'package:my_app/common/widgets/texts/product_title_text.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/chips/choice_chip.dart';

class UProductAttributes extends StatelessWidget {
  const UProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Column(
      children: [

        /// Selected Attributes Pricing and Description
        URoundedContainer(
          padding: EdgeInsets.all(USizes.md),
          backgroundColor: dark ? UColors.darkGrey : UColors.grey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Title, Price, Stock
              Row(
                children: [
                  /// Variation Heading
                  USectionHeading(title: 'Variation', showActionButton: false),
                  SizedBox(width: USizes.spaceBtwItems),

                  Column(
                    children: [

                      Row(
                        children: [
                          /// Text - Price
                          UProductTitleText(title: 'Price : ', smallSize: true),

                          /// Actual Price
                          Text('250', style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough)),
                          SizedBox(width: USizes.spaceBtwItems),

                          /// Sale Price
                          UProductPriceText(price: '200'),
                        ],
                      ),
                      /// Stock Status
                      Row(
                        children: [
                          UProductTitleText(title: 'Stock : ', smallSize: true),
                          Text('In Stock', style: Theme.of(context).textTheme.titleMedium),
                        ],
                      )
                    ],
                  )
                ],
              ),

              /// Attribute Description
              UProductTitleText(title: 'This is a Luxurious Bangle with Gold & Diamonds', smallSize: true,maxLines: 4),
            ],
          ),
        ),
        SizedBox(height: USizes.spaceBtwItems),

        /// Attributes
       Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           USectionHeading(title: 'Colors', showActionButton: false),
           SizedBox(height: USizes.spaceBtwItems / 2),
           Wrap(
             spacing: USizes.md,
             children: [
               UChoiceChip(text: 'Yellow', selected: true, onSelected: (value){},),
               UChoiceChip(text: 'Silver', selected: false, onSelected: (value){},),
               UChoiceChip(text: 'Pink', selected: false, onSelected: (value){},),
             ],
           )
         ],
       ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            USectionHeading(title: 'Sizes', showActionButton: false),
            SizedBox(height: USizes.spaceBtwItems / 2),
            Wrap(
              spacing: USizes.md,
              children: [
                UChoiceChip(text: 'Small', selected: true, onSelected: (value){},),
                UChoiceChip(text: 'Medium', selected: false, onSelected: (value){},),
                UChoiceChip(text: 'Large', selected: false, onSelected: (value){},),
              ],
            )
          ],
        ),
      ],
    );
  }
}

