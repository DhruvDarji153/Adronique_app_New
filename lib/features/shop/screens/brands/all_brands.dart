import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/brands/brand_card.dart';
import 'package:my_app/common/widgets/layouts/grid_layout.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/features/shop/screens/brands/brand_products.dart';
import 'package:my_app/utils/constants/sizes.dart';

class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(showBackArrow: true, title: Text('Brand',style: Theme.of(context).textTheme.headlineSmall)),

      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [

              /// Text brands
              USectionHeading(title: 'Brands', showActionButton: false),
              SizedBox(height: USizes.spaceBtwItems),

              /// Brand List
              UGridLayout(itemCount: 10, itemBuilder: (context, index) => UBrandCard(onTap: () => Get.to(() => BrandProductsScreen())), mainAxisExtent: 80),
            ],
          ),
        ),
      ),
    );
  }
}
