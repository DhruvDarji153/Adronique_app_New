import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/layouts/grid_layout.dart';
import 'package:my_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:my_app/features/shop/controllers/product/product_controller.dart';
import 'package:my_app/features/shop/screens/search_store/widgets/search_store_brands.dart';
import 'package:my_app/features/shop/screens/search_store/widgets/search_store_categories.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';

class SearchStoreScreen extends StatelessWidget {
  const SearchStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    RxString searchText = ''.obs;
    return Scaffold(
      appBar: UAppBar(showBackArrow: true, title: Text('Search', style: Theme.of(context).textTheme.headlineMedium)),
      body: SingleChildScrollView(
        child: Padding(
            padding: UPadding.screenPadding,
          child: Column(
            children: [
              /// Search Field
              Hero(
                tag: 'search_animation',
                child: Material(
                  color: Colors.transparent,
                  child: TextFormField(
                    decoration: InputDecoration(prefixIcon: Icon(Iconsax.search_normal), hintText: 'Search in store'),
                  onChanged: (value) => searchText.value = value,
                  ),
                ),
              ),

              /// Brand
             Obx((){
               if(searchText.value.isEmpty){
                 return Column(
                   children: [
                     SearchStoreBrands(),
                     SizedBox(height: USizes.spaceBtwSections),

                     /// Categories
                     SearchStoreCategories(),
                   ],
                 );
               }

               return FutureBuilder(
                   future: ProductController.instance.getAllProducts(),
                   builder: (context, snapshot) {

                     /// Handle Loading, Error, Empty
                     final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                     if(widget != null) return widget;

                     /// Data Found
                     final products = snapshot.data!;

                     final filteredProducts = products.where((product) => product.title.toLowerCase().contains(searchText.value.toLowerCase())).toList();

                     return UGridLayout(
                       itemCount: filteredProducts.length,
                       itemBuilder: (context, index) {
                         final product = filteredProducts[index];
                         return UProductCardVertical(product: product);
                       },
                     );
                   },
               );

             })
            ],
          ),
        ),
      ),
    );
  }
}




