import 'package:flutter/cupertino.dart';
import 'package:my_app/common/widgets/custom_shapes/rounded_edges_container.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'circular_container.dart';
import '../../../utils/constants/colors.dart';

class UPrimaryHeaderContainer extends StatelessWidget {
  const UPrimaryHeaderContainer({
    super.key,
    required this.child,
    required this.height,
  });

  final Widget child;
  final double height;
  @override
  Widget build(BuildContext context) {
    return URoundedEdgesContainer(
      child: Container(
        height: height,
        color: UColors.primary,
        child: Stack(
          children: [
      
            ///circular container
            Positioned(
              top: -240,
              right: 280,
              child: UCircularContainer(
                height: USizes.homePrimaryHeaderHeight,
                width: USizes.homePrimaryHeaderHeight,
                backgroundColor: UColors.white.withValues(alpha: 0.1),
              ),
            ),
      
            ///circular container
            Positioned(
              top: 220,
              right: -260,
              child: UCircularContainer(
                height: USizes.homePrimaryHeaderHeight,
                width: USizes.homePrimaryHeaderHeight,
                backgroundColor: UColors.white.withValues(alpha: 0.1),
              ),
            ),
      
            ///child
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 0, right: 0),
              child: child,
            )
          ],
        ),
      ),
    );
  }
}


