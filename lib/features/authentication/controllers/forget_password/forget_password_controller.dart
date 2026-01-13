import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/features/authentication/screens/forget_password/reset_password.dart';
import 'package:my_app/utils/helpers/network_manager.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class ForgetPasswordController extends GetxController{
  static ForgetPasswordController get instance => Get.find();


  /// Variables
  final email = TextEditingController();
  final forgetPasswordFormKey = GlobalKey<FormState>();


  /// Send email to forget password to user
  Future<void> sendPasswordResetEmail() async{
    try{

      // start loading
      UFullScreenLoader.openLoadingDialog('Processing your Request...', 'assets/animations/loading.json');

      // Check Internet Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      // Form validation
      if(!forgetPasswordFormKey.currentState!.validate()){
        UFullScreenLoader.stopLoading();
        return;
      }

      // send email to reset Password
      AuthenticationRepository.instance.sendPasswordResetEmail(email.text.trim());

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Success Message
      USnackBarHelpers.successSnackBar(title: 'Email Sent', message: 'Email Link Sent to Reset your Password');

      // Redirect
      Get.to(() => ResetPasswordScreen(email: email.text.trim()));
    } catch(e){
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Failed to Forget Password', message: e.toString());
    }
  }

  Future<void> resendPasswordResetEmail() async{
    try{

      // start loading
      UFullScreenLoader.openLoadingDialog('Processing your Request...', 'assets/animations/loading.json');

      // Check Internet Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      // send email to reset Password
      AuthenticationRepository.instance.sendPasswordResetEmail(email.text);

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Success Message
      USnackBarHelpers.successSnackBar(title: 'Email Sent', message: 'Email Link Sent to Reset your Password');

    } catch(e){
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Failed to Forget Password', message: e.toString());
    }
  }
}