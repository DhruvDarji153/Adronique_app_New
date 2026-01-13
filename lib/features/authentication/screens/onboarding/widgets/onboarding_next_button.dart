import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/features/authentication/controllers/onboarding/onboarding_controller.dart';

import '../../../../../common/widgets/button/elevated_button.dart';
import '../../../../../utils/constants/sizes.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.intance;
    return Positioned(
        left: 0,
        right: 0,
        bottom: USizes.spaceBtwItems / 0.4,
        child: UElevatedButton(
          child: Obx(()=> Text(controller.currentIndex.value == 2 ? 'Get Started' : 'Next')),
          onPressed: controller.nextPage
        ));
  }
}