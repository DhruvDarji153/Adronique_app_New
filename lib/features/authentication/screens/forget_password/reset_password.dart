import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/button/elevated_button.dart';
import 'package:my_app/features/authentication/controllers/forget_password/forget_password_controller.dart';
import 'package:my_app/features/authentication/screens/login/login.dart';
import 'package:my_app/utils/constants/images.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/constants/texts.dart';
import 'package:my_app/utils/helpers/device_helpers.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;
  @override
  Widget build(BuildContext context) {
    final controller = ForgetPasswordController.instance;
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.offAll(() => LoginScreen()) , icon: Icon(CupertinoIcons.clear)),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              ///Image
              Image.asset(UImages.mailSentImage, height: UDeviceHelper.getScreenWidth(context) * 0.7),
              ///Title
              Text(UTexts.resetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium),
              SizedBox(height: USizes.spaceBtwSections /2),

              ///Email
              Text(email, style: Theme.of(context).textTheme.bodyMedium),
              SizedBox(height: USizes.spaceBtwItems),

              ///SubTitle
              Text(UTexts.resetPasswordSubTitle, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
              SizedBox(height: USizes.spaceBtwSections),

              ///Done
              UElevatedButton(onPressed: () => Get.offAll(() => LoginScreen()), child: Text(UTexts.done)),
              ///Resend Email
              SizedBox(
                width: double.infinity,
              ),
              TextButton(onPressed: controller.resendPasswordResetEmail, child: Text(UTexts.resendEmail)),
            ],
          ),
        ),
      ),
    );
  }
}
