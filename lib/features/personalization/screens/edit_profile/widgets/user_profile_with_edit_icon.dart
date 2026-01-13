import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';

import '../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../common/widgets/images/user_profile_logo.dart';

class UserProfileWithEditIcon extends StatelessWidget {
  const UserProfileWithEditIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Stack(
      children: [
        /// UserProfile
        Center(child: UserProfileLogo()),

        Obx(
    () {
      if(controller.isProfileUploading.value){
        return SizedBox();
    }
      return Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          right: 0,
          child: Center(child: Center(child: UCircularIcon(icon: Iconsax.edit, onPressed: controller.updateUserProfilePicture))));
    }
        ),
      ],
    );
  }
}
