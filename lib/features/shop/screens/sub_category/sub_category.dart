import 'package:flutter/material.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/utils/constants/sizes.dart';
import '../../../../common/widgets/products/product_cards/product_card_horizontal.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Necklace', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
        child: Column(
          children: [

            /// Sub Category
            USectionHeading(title: 'Party Wear', onPressed: (){}),
            SizedBox(height: USizes.spaceBtwItems / 2),

            /// Horizontal Product card
            SizedBox(
                height: 120,
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: USizes.spaceBtwItems / 2),
                  itemCount: 10,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                  return UProductCardHorizontal();
                },
                )),

            SizedBox(height: USizes.spaceBtwItems),
            /// Sub Category
            USectionHeading(title: 'Festival Wear', onPressed: (){}),
            SizedBox(height: USizes.spaceBtwItems / 2),

            /// Horizontal Product card
            SizedBox(
                height: 120,
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: USizes.spaceBtwItems / 2),
                  itemCount: 10,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return UProductCardHorizontal();
                  },
                )),

            SizedBox(height: USizes.spaceBtwItems),
            /// Sub Category
            USectionHeading(title: 'Short Necklace', onPressed: (){}),
            SizedBox(height: USizes.spaceBtwItems / 2),

            /// Horizontal Product card
            SizedBox(
                height: 120,
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: USizes.spaceBtwItems / 2),
                  itemCount: 10,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return UProductCardHorizontal();
                  },
                )),
          ],
        ),
        ),
      ),
    );
  }
}

