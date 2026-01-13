import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';
import 'package:my_app/features/personalization/screens/change_name/change_name.dart';
import 'package:my_app/features/personalization/screens/edit_profile/widgets/user_profile_with_edit_icon.dart';
import 'package:my_app/utils/constants/sizes.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller= UserController.instance;
    return Scaffold(
      appBar: UAppBar(showBackArrow: true,title: Text('Edit Profile', style: Theme.of(context).textTheme.headlineSmall)),
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Column(
            children: [
              /// User Profile with edit icon
              UserProfileWithEditIcon(),
              SizedBox(height: USizes.spaceBtwSections),

              /// Divider or row
              Divider(),
              SizedBox(height: USizes.spaceBtwItems),

              /// Account heading
              USectionHeading(title: 'Account Settings', showActionButton: false),
              SizedBox(height: USizes.spaceBtwItems),
              Obx(() => UserDetailRow(title: 'Name :', value: controller.user.value.fullName, onTap: () => Get.to(() => ChangeNameScreen()))),
              UserDetailRow(title: 'Username :', value: controller.user.value.username, onTap: (){}),
              SizedBox(height: USizes.spaceBtwItems),

              /// Divider or row
              Divider(),
              SizedBox(height: USizes.spaceBtwItems),

              /// Profile Heading
              USectionHeading(title: 'Profile Settings', showActionButton: false),
              SizedBox(height: USizes.spaceBtwItems),

              /// Profile Setting
              UserDetailRow(title: 'User Id :', value: controller.user.value.id, onTap: (){}),
              UserDetailRow(title: 'Email :', value: controller.user.value.email, onTap: (){}),
              UserDetailRow(title: 'Phone Number :', value: '+91 ${controller.user.value.phoneNumber}', onTap: (){}),
              UserDetailRow(title: 'Gender :', value: 'Male', onTap: (){}),
              SizedBox(height: USizes.spaceBtwItems),

              Divider(),
              SizedBox(height: USizes.spaceBtwItems),

              TextButton(onPressed: controller.deleteAccountWarningPopup, child: Text('Close Account', style: TextStyle(color: Colors.red))),
            ],
          ),
        ),
      ),
    );
  }
}

class UserDetailRow extends StatelessWidget {
  const UserDetailRow({
    super.key,
    required this.title,
    required this.value,
    this.icon = Iconsax.arrow_right_34,
    required this.onTap,
  });

  final String title, value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: USizes.spaceBtwItems / 1.5),
        child: Row(
          children: [
            Expanded(
                flex: 3,
                child: Text(title, style: Theme.of(context).textTheme.bodySmall, overflow: TextOverflow.ellipsis)),
            Expanded(
                flex: 5,
                child: Text(value, style: Theme.of(context).textTheme.bodyMedium, overflow: TextOverflow.ellipsis)),
            Expanded(child: Icon(icon, size: USizes.iconSm)),
          ],
        ),
      ),
    );
  }
}

