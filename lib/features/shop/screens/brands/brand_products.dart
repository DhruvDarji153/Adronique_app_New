import 'package:flutter/material.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/brands/brand_card.dart';
import 'package:my_app/utils/constants/sizes.dart';
import '../../../../common/widgets/products/sortable_products.dart';

class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Adronique', style: Theme.of(context).textTheme.headlineSmall),
      ),

      body: SingleChildScrollView(
        child: Padding(padding: UPadding.screenPadding, child: Column(
          children: [

            UBrandCard(),
            SizedBox(height: USizes.spaceBtwSections),

            USortableProducts(),
          ],
        ),),
      ),
    );
  }
}
