import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/features/shop/controllers/home/home_controller.dart';
import 'package:my_app/features/shop/controllers/product/product_controller.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/features/shop/screens/all_products/all_products.dart';
import 'package:my_app/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:my_app/features/shop/screens/home/widgets/home_categories.dart';
import 'package:my_app/common/widgets/custom_shapes/primary_header_container.dart';
import 'package:my_app/features/shop/screens/home/widgets/promo_slider.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../common/widgets/textfields/search_bar.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constants/sizes.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    final productController = Get.put(ProductController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Upper Part
            Stack(
              children: [
                SizedBox(height: USizes.homePrimaryHeaderHeight + 10),
        
                UPrimaryHeaderContainer(
                  height: USizes.homePrimaryHeaderHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UHomeAppBar(),
                      SizedBox(height: USizes.spaceBtwSections),
        
                      /// Home Collections
                      UHomeCategories(),
                    ],
                  ),
                ),
        
                ///Search bar
                USearchBar(),
              ],
            ),
        
            /// Lower Part
        
            Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
              child: Column(
                children: [
                  /// Banners
                  UPromoSlider(),
                  const SizedBox(height: USizes.spaceBtwSections),
        
                  /// Section Heading
                  USectionHeading(title: 'Popular Products', onPressed: () => Get.to(() => AllProductsScreen(
                    title: 'Popular Products',
                    futureMethod: productController.getAllFeaturedProduct(),
                  ))),
                  const SizedBox(height: USizes.spaceBtwItems),
        
                  /// Grid View of Home Product Card
                  Obx(
                    (){

                      if(productController.isLoading.value){
                        return const Center(child: CircularProgressIndicator());
                      }

                      if(productController.featuredProducts.isEmpty){
                        return Center(child: Text('Products Not Found!'));
                      }

                      return UGridLayout(
                        itemCount: productController.featuredProducts.length,
                        itemBuilder: (context, index){
                          ProductModel product = productController.featuredProducts[index];
                          return UProductCardVertical(product: product);
                        },
                      );
                    }
                  ),
                  SizedBox(height: USizes.spaceBtwItems),

                  /// Banners
                  UPromoSlider(),
                  SizedBox(height: USizes.spaceBtwItems),

                  /// Section Heading
                  USectionHeading(title: 'Luxurious Products', onPressed: (){}),
                  const SizedBox(height: USizes.spaceBtwItems),

                  /// Grid View of Home Product Card
                  Obx(
                    (){

                      if(productController.isLoading.value){
                        return const Center(child: CircularProgressIndicator());
                      }

                      if(productController.featuredProducts.isEmpty){
                        return Center(child: Text('Products Not Found!'));
                      }

                      return UGridLayout(
                        itemCount: productController.featuredProducts.length,
                        itemBuilder: (context, index){
                          ProductModel product = productController.featuredProducts[index];
                          return UProductCardVertical(product: product);
                        },
                      );
                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}





