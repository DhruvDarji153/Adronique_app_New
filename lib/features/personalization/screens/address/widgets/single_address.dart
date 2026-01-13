import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/custom_shapes/rounded_container.dart';
import '../../../../../utils/constants/sizes.dart';

class USingleAddress extends StatelessWidget {
  const USingleAddress({
    super.key,
    required this.isSelected
  });

  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return URoundedContainer(
      width: double.infinity,
      showBorder: true,
      backgroundColor: isSelected ? UColors.primary.withValues(alpha: 0.5) : Colors.transparent,
      borderColor: isSelected ? Colors.transparent : dark ? UColors.darkerGrey : UColors.grey,
      padding: EdgeInsets.all(USizes.md),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Name
              Text('Unknown Pro', style: Theme.of(context).textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
              SizedBox(height: USizes.spaceBtwItems / 2),

              /// Phone Number
              Text('+91 1234567890', maxLines: 1, overflow: TextOverflow.ellipsis),
              SizedBox(height: USizes.spaceBtwItems / 2),

              /// Addresses
              Text('House No.11, Gujrat, Vaso-387380'),
            ],
          ),
          if(isSelected) Positioned(
              top: 0,
              bottom: 0,
              right: 6,
              child: Icon(Iconsax.tick_circle5)),
        ],
      ),
    );
  }
}
