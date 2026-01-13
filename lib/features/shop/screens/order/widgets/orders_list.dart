import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/widgets/custom_shapes/rounded_container.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

class UOrdersListItems extends StatelessWidget {
  const UOrdersListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: USizes.spaceBtwItems),
      itemCount: 10,
      itemBuilder: (context, index) {
      return URoundedContainer(
        showBorder: true,
        backgroundColor: dark ? UColors.dark : UColors.light,
        padding: EdgeInsets.all(USizes.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Row - 1
            Row(
              children: [

                /// Ship Icon
                Icon(Iconsax.ship),
                SizedBox(width: USizes.spaceBtwItems / 2),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Title
                      Text('Processing', style: Theme.of(context).textTheme.bodyLarge!.apply(color: UColors.primary, fontWeightDelta: 1)),

                      /// Book Date
                      Text('01 Jan 2025', style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
                IconButton(onPressed: (){}, icon: Icon(Iconsax.arrow_right_34,size: USizes.iconSm)),
              ],
            ),
            SizedBox(height: USizes.spaceBtwItems),

            /// Row - 2
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [

                      /// Tag Icons
                      Icon(Iconsax.tag),
                      SizedBox(width: USizes.spaceBtwItems / 2),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// order and order number
                            Text('Order', style: Theme.of(context).textTheme.labelMedium),
                            Text('[ # 233443 ]', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Row(
                    children: [

                      /// Calender Icon
                      Icon(Iconsax.calendar),
                      SizedBox(width: USizes.spaceBtwItems / 2),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// Shipping date and deliverd date
                            Text('Shipping Date', style: Theme.of(context).textTheme.labelMedium),
                            Text('15 Jan 2025', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ],
        ),
      );
    },);
  }
}
