import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/features/authentication/controllers/login/login_controller.dart';
import 'package:my_app/features/authentication/screens/login/widgets/login_form.dart';
import 'package:my_app/features/authentication/screens/login/widgets/login_header.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/constants/texts.dart';
import '../../../../common/widgets/button/social_buttons.dart';
import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/signin_signup_logo.dart';

class LoginScreen extends StatelessWidget{
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    Get.put(LoginController());

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
        
              ULoginLogo(),
              SizedBox(height: USizes.spaceBtwSections),
              /// SizedBox(height: USizes.spaceBtwSections),
              ///Headder
              ///title & subtitle
              ULoginHeader(),
        
              SizedBox(height: USizes.spaceBtwSections),
        
              /// form
              ULoginForm(),
        
              SizedBox(height: USizes.spaceBtwSections),
        
              /// divider
        
              UFormDivider(title: UTexts.orSignInWith),
        
              /// footer
        
              SizedBox(height: USizes.spaceBtwSections),
        
              USocialButtons()
            ],
          ),
        ),
      ),
    );
  }
}