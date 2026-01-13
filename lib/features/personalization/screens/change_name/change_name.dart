import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/button/elevated_button.dart';
import 'package:my_app/features/personalization/controllers/change_name_controller.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/constants/texts.dart';
import 'package:my_app/utils/validators/validation.dart';

class ChangeNameScreen extends StatelessWidget {
  const ChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
   final controller = Get.put(ChangeNameController());
    return Scaffold(
      /// Appbar
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Updated Name',style: Theme.of(context).textTheme.headlineSmall)),

      /// Body
      body: SingleChildScrollView(
        child: Padding(
            padding: UPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Text heading
              Text('Update your Name to keep Profile Accurate and Personalized.',
              style: Theme.of(context).textTheme.labelMedium),
              SizedBox(height: USizes.spaceBtwSections),


              /// Form
              Form(
                key: controller.updateUserFormKey,
                  child: Column(
                    children: [
                      /// First Name
                      TextFormField(
                        controller: controller.firstName,
                        validator: (value) => UValidator.validateEmptyText('First Name', value),
                        decoration: InputDecoration(labelText: UTexts.firstName,prefixIcon: Icon(Iconsax.user)),
                      ),

                      /// Last name
                      TextFormField(
                        controller: controller.lastName,
                        validator: (value) => UValidator.validateEmptyText('Last Name', value),
                        decoration: InputDecoration(labelText: UTexts.lastName,prefixIcon: Icon(Iconsax.edit)),
                      ),
                    ],
                  ),
              ),
              SizedBox(height: USizes.spaceBtwSections),

              /// Save Button
              UElevatedButton(onPressed: controller.updateUserName, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
