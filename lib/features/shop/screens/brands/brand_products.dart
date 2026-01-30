import 'package:flutter/material.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/brands/brand_card.dart';
import 'package:my_app/common/widgets/shimmer/vertical_product_shimmer.dart';
import 'package:my_app/features/shop/controllers/brand/brand_controller.dart';
import 'package:my_app/features/shop/models/brand_model.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';
import '../../../../common/widgets/products/sortable_products.dart';

class BrandProductsScreen extends StatelessWidget {
  const BrandProductsScreen({super.key, required this.title, required this.brand});

  final String title;
  final BrandModel brand;
  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),

      body: SingleChildScrollView(
        child: Padding(padding: UPadding.screenPadding, child: Column(
          children: [

            UBrandCard(brand: brand),
            SizedBox(height: USizes.spaceBtwSections),

            FutureBuilder(
              future: controller.getBrandProducts(brand.id),
              builder: (context, snapshot) {

                /// handle loading,error and empty states
                const loader = UVerticalProductShimmer();
                Widget? widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);
                if(widget != null) return widget;

                /// Data Found
                List<ProductModel> products = snapshot.data!;
                return USortableProducts(products: products);
              }
            ),
          ],
        ),),
      ),
    );
  }
}
