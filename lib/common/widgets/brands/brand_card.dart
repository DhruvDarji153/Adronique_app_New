import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/images.dart';
import '../../../utils/constants/sizes.dart';
import '../custom_shapes/rounded_container.dart';
import '../images/rounded_image.dart';
import '../texts/brand_title_with_verify_icon.dart';

class UBrandCard extends StatelessWidget {
  const UBrandCard({
    super.key,
    this.showBorder = true,
    this.onTap,
  });

  final bool showBorder;
  final VoidCallback ? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: URoundedContainer(
        height: USizes.brandCardHeight,
        showBorder: showBorder,
        padding: EdgeInsets.all(USizes.sm),
        backgroundColor: Colors.transparent,
        child: Row(
          /// Brand Image
          children: [
            Flexible(
              child: URoundedImage(
                  imageUrl: UImages.adronique,
                backgroundColor: Colors.transparent,
              ),
            ),
            SizedBox(height: USizes.spaceBtwItems / 2),

            /// Right Portion
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Brand name and verify tag
                  UBrandTitleWithVerifyIcon(title: 'Adronique', brandTextSize: TextSizes.small),
                  Text('175 Products', style: Theme.of(context).textTheme.labelSmall, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
