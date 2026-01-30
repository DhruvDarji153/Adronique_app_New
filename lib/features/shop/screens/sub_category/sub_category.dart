import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/shimmer/horizontal_product_shimmer.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/features/shop/controllers/category/category_controller.dart';
import 'package:my_app/features/shop/models/category_model.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/features/shop/screens/all_products/all_products.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';
import '../../../../common/widgets/products/product_cards/product_card_horizontal.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key, required this.category});

  final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(category.name, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
        child: Column(
          children: [

           /// fetch Sub-Categories for category
            FutureBuilder(
               future: controller.getSubCategories(category.id),
               builder: (context, snapshot) {

                 /// Handle Loader, Error, Empty
                 const loader = UHorizontalProductShimmer();
                 final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot,loader: loader);
                 if(widget != null) return widget;


                 /// Data Found - Subcategories Found
                 List<CategoryModel> subCategories = snapshot.data!;
                 return ListView.builder(
                   shrinkWrap: true,
                     itemCount: subCategories.length,
                     physics: NeverScrollableScrollPhysics(),
                     itemBuilder: (context, index) {
                       CategoryModel subCategory = subCategories[index];

                       /// fetch products for Sub Categories
                       return FutureBuilder(
                          future: controller.getCategoryProducts(categoryId: subCategory.id),
                          builder: (context, snapshot) {

                            /// handle Error, Loading, Empty
                            final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);
                            if(widget != null) return widget;

                            /// Data Found
                            List<ProductModel> products = snapshot.data!;
                            return Column(
                              children: [
                                /// Sub Category
                                USectionHeading(title: subCategory.name, onPressed: () => Get.to(() => AllProductsScreen(
                                    title: subCategory.name,
                                  futureMethod: controller.getCategoryProducts(categoryId: subCategory.id, limit: -1),
                                ))),
                                SizedBox(height: USizes.spaceBtwItems / 2),

                                /// Horizontal Product card
                                SizedBox(
                                    height: 120,
                                    child: ListView.separated(
                                      separatorBuilder: (context, index) => SizedBox(width: USizes.spaceBtwItems / 2),
                                      itemCount: products.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {

                                        ProductModel product = products[index];
                                        return UProductCardHorizontal(product: product);
                                      },
                                    )),
                              ],
                            );
                          },
                      );
                     },
                 );
               },
           )


          ],
        ),
        ),
      ),
    );
  }
}

