import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app/common/widgets/button/elevated_button.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:my_app/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:my_app/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:my_app/features/shop/screens/product_details/widgets/product_thumbnail_and_slider.dart';
import 'package:my_app/utils/constants/enums.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';
import 'package:readmore/readmore.dart';

import '../../../../common/style/padding.dart';
import '../../models/product_model.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      /// Body
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product image with slider
            UProductThumbnailAndSlider(product: product),

            /// Product details
           Padding(
             padding: UPadding.screenPadding,
             child: Column(
               children: [
                 /// Price, Title, Stock and Brand
                 UProductMetaData(product: product),
                 SizedBox(height: USizes.spaceBtwItems),

                 /// Attribute
                 if(product.productType == ProductType.variable.toString())...[
                   UProductAttributes(product: product),
                   SizedBox(height: USizes.spaceBtwSections),
                 ],


                 /// Checkout Button
                 UElevatedButton(onPressed: (){}, child: Text('Checkout')),
                 SizedBox(height: USizes.spaceBtwItems),

                 /// Description
                 USectionHeading(title: 'Description',showActionButton: false),
                 SizedBox(height: USizes.spaceBtwItems),

                 ReadMoreText(
                   product.description ?? '',
                   trimLines: 2,
                   trimMode: TrimMode.Line,
                   trimCollapsedText: ' Read More',
                   trimExpandedText: ' Less',
                   moreStyle: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w800),
                   lessStyle: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w800),
                 ),
                 SizedBox(height: USizes.spaceBtwSections),
               ],
             ),
           ),
          ],
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: UBottomAddToCart(product: product),
    );
  }
}

