import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/common/widgets/shimmer/vertical_product_shimmer.dart';
import 'package:my_app/features/shop/controllers/category/category_controller.dart';
import 'package:my_app/features/shop/models/category_model.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/features/shop/screens/all_products/all_products.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';
import '../../../../../common/widgets/brands/brand_showcase.dart';
import '../../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/images.dart';
import '../../../../../utils/constants/sizes.dart';
import 'category_brands.dart';

class UCategoryTab extends StatelessWidget {
  const UCategoryTab({
    super.key,
    required this.category,
  });

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
          child: Column(
            children: [
              CategoryBrands(category: category),
              SizedBox(height: USizes.spaceBtwItems),

              /// You might heading
              USectionHeading(
                  title: 'You might Like', onPressed: () => Get.to(() => AllProductsScreen(
                  title: category.name,
                futureMethod: controller.getCategoryProducts(categoryId: category.id, limit: -1),
              ))),

              /// Grid Layout Products
              FutureBuilder(
                  future: controller.getCategoryProducts(categoryId: category.id),
                  builder: (context, snapshot) {

                    /// Handle Error, Loader and Empty State
                    const loader = UVerticalProductShimmer(itemCount: 4);
                    final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);
                    if(widget != null) return widget;

                    /// Data Found
                    List<ProductModel> products = snapshot.data!;
                    return UGridLayout(
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        ProductModel product = products[index];
                        return UProductCardVertical(product: product,
                        );
                      });
                  },
              ),
              SizedBox(height: USizes.spaceBtwSections),
            ],
          ),
        ),
      ],
    );
  }
}