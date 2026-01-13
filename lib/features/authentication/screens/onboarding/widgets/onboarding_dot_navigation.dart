import 'package:flutter/cupertino.dart';
import 'package:my_app/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../utils/helpers/device_helpers.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cotroller = OnBoardingController.intance;
    return Positioned(
        bottom: UDeviceHelper.getBottomNavigationBarHeight() * 6.2,
        left: UDeviceHelper.getScreenWidth(context) / 3,
        right: UDeviceHelper.getScreenWidth(context) / 3,
        child: SmoothPageIndicator(
          controller: cotroller.pageController,
          onDotClicked: cotroller.dotNavigationClick,
          count: 3,
          effect: ExpandingDotsEffect(
            dotHeight: 6.0,
          ),

        ));
  }
}