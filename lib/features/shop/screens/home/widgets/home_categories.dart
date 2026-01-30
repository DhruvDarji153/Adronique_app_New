import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/common/widgets/shimmer/category_shimmer.dart';
import 'package:my_app/features/shop/controllers/category/category_controller.dart';
import 'package:my_app/features/shop/models/category_model.dart';
import 'package:my_app/features/shop/screens/sub_category/sub_category.dart';
import '../../../../../common/widgets/image_text/vertical_image_text.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/texts.dart';

class UHomeCategories extends StatelessWidget {
  const UHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryController());
    return Padding(
      padding: const EdgeInsets.only(left: USizes.spaceBtwSections),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Heading
          Text(
            UTexts.popularCategories,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: UColors.white),
          ),
          SizedBox(height: USizes.spaceBtwSections / 3),

          /// Collection Listview
          Obx(
            (){

              final categories = controller.featuredCategories;

              /// Loading State
              if(controller.isCategoriesLoading.value){
                return UCategoryShimmer(itemCount: 6);
              }

              /// Empty state
              if(categories.isEmpty){
                return Text('Categories are Not Found');
              }

              // Data found
              return SizedBox(
                height: 80,
                child: ListView.separated(
                  separatorBuilder: (context, index) =>
                      SizedBox(width: USizes.spaceBtwItems),
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    CategoryModel category = categories[index];
                    return UVerticalImageText(
                      title: category.name,
                      image: category.image,
                      textColor: UColors.white,
                      onTap: () => Get.to(() => SubCategoryScreen(category: category)),
                    );
                  },
                ),
              );
            }
          ),
        ],
      ),
    );
  }
}
