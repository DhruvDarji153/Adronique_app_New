import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/data/repositories/user/user_repository.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';
import 'package:my_app/navigation_menu.dart';
import 'package:my_app/utils/helpers/network_manager.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class ChangeNameController extends GetxController{
  static ChangeNameController get instance => Get.find();

  /// Variables
  final _userController = UserController.instance;
  final _userRepository = UserRepository.instance;

  final firstName = TextEditingController();
  final lastName = TextEditingController();

  final updateUserFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    initializeNames();
    super.onInit();
  }
  void initializeNames(){
    firstName.text = _userController.user.value.firstName;
    lastName.text = _userController.user.value.lastName;
  }

  Future<void> updateUserName() async{
    try{

      // Start Loading
      UFullScreenLoader.openLoadingDialog('We are updating your Information. Please Wait...', 'assets/animations/loading.json');

      // Check Internet connection
      bool isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        return;
      }
      // Form Validation
      if(!updateUserFormKey.currentState!.validate()){
        UFullScreenLoader.stopLoading();
        return;
      }

      // Update user Name from firestore
      Map< String, dynamic> map = {'firstName' : firstName.text, 'lastName' : lastName.text};
      await _userRepository.updateSingleField(map);

      // Update user from RX User
      _userController.user.value.firstName = firstName.text;
      _userController.user.value.lastName = lastName.text;
      _userController.user.refresh();


      // Redirect
      Get.back();

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Success message
      USnackBarHelpers.successSnackBar(title: 'Congratulations', message: 'Your Name Updated Successfully.');

    } catch(e){
      // Stop Loading
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Name Update Failed!', message: e.toString());
    }
  }
}