import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/features/shop/controllers/brand/brand_controller.dart';
import 'package:my_app/features/shop/models/brand_model.dart';
import 'package:my_app/features/shop/screens/brands/all_brands.dart';
import 'package:my_app/features/shop/screens/brands/brand_products.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/image_text/vertical_image_text.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/images.dart';
import '../../../../../utils/constants/sizes.dart';

class SearchStoreBrands extends StatelessWidget {
  const SearchStoreBrands({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandController());
    bool dark = UHelperFunctions.isDarkMode(context);
    return Obx(() {
      /// Loading
      if (controller.isLoading.value)
        return Center(child: CircularProgressIndicator());

      /// Empty
      if (controller.allBrands.isEmpty) return Text('No Brands Found!');

      /// Data Found
      List<BrandModel> brands = controller.allBrands.take(10).toList();
      return Column(
        children: [
          USectionHeading(
            title: 'Brands',
            onPressed: () => Get.to(() => BrandScreen()),
          ),
          SizedBox(height: USizes.spaceBtwItems),
          Wrap(
            spacing: USizes.spaceBtwItems,
            runSpacing: USizes.spaceBtwItems,
            children: brands
                .map(
                  (brand) => UVerticalImageText(
                    onTap: () => Get.to(() => BrandProductsScreen(title: brand.name, brand: brand)),

                    title: brand.name,
                    image: brand.image,
                    textColor: dark ? UColors.white : UColors.black,
                  ),
                )
                .toList(),
          ),
        ],
      );
    });
  }
}
