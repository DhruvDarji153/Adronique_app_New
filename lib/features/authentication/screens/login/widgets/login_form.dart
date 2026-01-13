import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/features/authentication/controllers/login/login_controller.dart';
import 'package:my_app/features/authentication/screens/forget_password/forget_password.dart';
import 'package:my_app/features/authentication/screens/signup/signup.dart';
import 'package:my_app/utils/validators/validation.dart';
import '../../../../../common/widgets/button/elevated_button.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/texts.dart';

class ULoginForm extends StatelessWidget {
  const ULoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    return Form(
      key: controller.loginFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///email
          TextFormField(
            controller: controller.email,
            validator: (value) => UValidator.validateEmail(value),
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.sms),
              labelText: UTexts.email,
            ),
          ),
          SizedBox(height: USizes.spaceBtwInputFields),
      
          /// password
          Obx(
              () => TextFormField(
              validator: (value) => UValidator.validateEmptyText('Password', value),
              controller: controller.password,
              obscureText: controller.isPasswordVisible.value,
              decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.password_check),
                labelText: UTexts.password,
                suffixIcon: IconButton(
                    onPressed: () => controller.isPasswordVisible.toggle(),
                    icon: Icon(controller.isPasswordVisible.value ? Iconsax.eye_slash : Iconsax.eye)),
              ),
            ),
          ),
          SizedBox(height: USizes.spaceBtwInputFields / 2),
      
          ///Remember me
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ///remember
              Row(
                children: [
                  Obx(() => Checkbox(value: controller.rememberMe.value, onChanged: (value) => controller.rememberMe.toggle())),
                  Text(UTexts.rememberMe),
                ],
              ),
      
              ///forgot Password
              TextButton(
                onPressed: () => Get.to(() => ForgetPassword()),
                child: Text(UTexts.forgetPassword),
              ),
            ],
          ),
      
          SizedBox(height: USizes.spaceBtwSections / 2),
          /// signin
          UElevatedButton(onPressed: controller.loginWithEmailAndPassword, child: Text(UTexts.signIn)),
      
          SizedBox(height: USizes.spaceBtwItems / 4),
      
          ///Create an account
          SizedBox(
            width: double.infinity,
              child: OutlinedButton(onPressed: () => Get.to(() => SignupScreen()), child: Text(UTexts.createAccount))),
        ],
      ),
    );
  }
}