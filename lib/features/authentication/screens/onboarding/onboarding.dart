import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:my_app/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:my_app/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:my_app/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:my_app/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:my_app/utils/constants/images.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/texts.dart';

class OnboardingScreen extends StatelessWidget{
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context){
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
        child: Stack(
          children: [

            /// after splash screen image,title,subtitle,scrall page
            PageView(
              controller: controller.pageController,
             onPageChanged: controller.updatePageIndicator,
             children: [
               OnBoardingPage(animation: UImages.onboarding1Animation,title: UTexts.onBoardingTitle1,subTitle: UTexts.onBoardingSubTitle1,),
               OnBoardingPage(animation: UImages.onboarding2Animation,title: UTexts.onBoardingTitle2,subTitle: UTexts.onBoardingSubTitle2,),
               OnBoardingPage(animation: UImages.onboarding3Animation,title: UTexts.onBoardingTitle3,subTitle: UTexts.onBoardingSubTitle3,),
              ],
            ),
            /// Button Indicator
            OnBoardingDotNavigation(),
            /// Bottom Button
            OnboardingNextButton(),
            /// Skip Button
            OnBoardingSkipButton()
          ],
        ),
      ),
    );
  }
}









