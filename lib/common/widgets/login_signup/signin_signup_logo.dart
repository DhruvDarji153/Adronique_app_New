import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/images.dart';
import '../../../utils/constants/sizes.dart';

class ULoginLogo extends StatelessWidget {
  const ULoginLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            /// border: Border.all(color: UColors.grey),
            /// borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(onPressed: (){}, icon: Image.asset(UImages.logo, height: USizes.iconLg,width: USizes.iconLg)),
        ),
      ],
    );
  }
}