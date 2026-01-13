import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/button/elevated_button.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/validators/validation.dart';

import '../../../../../utils/constants/texts.dart';

class ReAuthenticateUserForm extends StatelessWidget {
  const ReAuthenticateUserForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Scaffold(
      appBar: UAppBar(showBackArrow: true, title: Text('Re-Authentication')),

      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Form(
            key: controller.reAuthFormKey,
            child: Column(
              children: [
                /// E-mail
                TextFormField(
                  controller: controller.email,
                  validator: UValidator.validateEmail,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.direct_right),
                    labelText: UTexts.email,
                  ),
                ),

                SizedBox(height: USizes.spaceBtwSections),
                /// Password
                Obx(
                  () => TextFormField(
                    controller: controller.password,
                    obscureText: controller.isPasswordVisible.value,
                    validator: (value) =>
                        UValidator.validateEmptyText('Password', value),
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.password_check),
                      labelText: UTexts.password,
                      suffixIcon: IconButton(
                        onPressed: () => controller.isPasswordVisible.toggle(),
                        icon: Icon(controller.isPasswordVisible.value ? Iconsax.eye : Iconsax.eye_slash),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: USizes.spaceBtwSections),
                /// Verify Button
                UElevatedButton(onPressed: controller.reAuthenticateUser, child: Text('Verify')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
