import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../utils/constants/sizes.dart';
import '../layouts/grid_layout.dart';

class USortableProducts extends StatelessWidget {
  const USortableProducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        /// Filter Field
        DropdownButtonFormField(
          decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value){},
          items: ['Low to High', 'High to Low', 'Newest'].map((filter) {
            return DropdownMenuItem(value: filter, child: Text(filter));
          },).toList(),
        ),

        SizedBox(height: USizes.spaceBtwSections),

        /// Products
        UGridLayout(itemCount: 10, itemBuilder: (context, index) => UProductCardVertical()),
      ],
    );
  }
}
