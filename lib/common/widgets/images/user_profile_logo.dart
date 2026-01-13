import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/common/widgets/shimmer/shimmer_effect.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';
import 'package:my_app/utils/constants/images.dart';

import 'circular_image.dart';

class UserProfileLogo extends StatelessWidget {
  const UserProfileLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Obx(
        (){
          bool isProfileAvailable = controller.user.value.profilePicture.isNotEmpty;

          /// loading state
          if(controller.isProfileUploading.value){
            return UShimmerEffect(width: 120.0, height: 120.0,radius: 120);
          }

          return UCircularImage(
              image: isProfileAvailable ? controller.user.value.profilePicture : UImages.profileLogo,
              height: 125.0,
              width: 125.0,
              borderWidth: 5.0,
              padding: 0,

              isNetworkImage: isProfileAvailable);
        }
    );
  }
}
