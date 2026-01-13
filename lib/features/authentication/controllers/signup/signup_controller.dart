import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/data/repositories/user/user_repository.dart';
import 'package:my_app/features/authentication/models/user_model.dart';
import 'package:my_app/features/authentication/screens/signup/verify_email.dart';
import 'package:my_app/utils/helpers/network_manager.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class SignUpController extends GetxController{
  static SignUpController get instance => Get.find();

  /// Variables
  final signUpFormKey = GlobalKey<FormState>();
  RxBool isPasswordVisible = false.obs;
  RxBool privacyPolicy = false.obs;

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();

  /// Function to register the user with email and password
  Future<void> registerUser() async{
    try{

      // Start Loading
      UFullScreenLoader.openLoadingDialog('We are Processing with Your Information...', 'assets/animations/loading.json');

      // Check Internet-Connectivity
      bool isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection.');
        return;
      }

      // Check Privacy Policy
      if(!privacyPolicy.value){
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'Accept Privacy Policy', message: 'In Order to Create an Account, You must Read and Accept the Privacy Policy & Terms of Use.');
        return;
      }

      // Form Validation
      if(!signUpFormKey.currentState!.validate()) return;

      /// Register the user using Firebase Authentication
      UserCredential userCredential = await AuthenticationRepository.instance.registerUser(email.text.trim(), password.text.trim());

      /// create user model
      UserModel userModel = UserModel(
          id: userCredential.user!.uid,
          firstName: firstName.text,
          lastName: lastName.text,
          username: '${firstName.text}${lastName.text}1234',
          email: email.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          profilePicture: '',
      );

      /// Save user record
      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(userModel);

      /// Success Message
      USnackBarHelpers.successSnackBar(title: 'Congratulations !', message: 'Your Account has been created ! Please Verify Your E-mail to Continue.');

      /// Stop Loading
      UFullScreenLoader.stopLoading();

      // redirect to verify email Screen
      Get.to(() => VerifyEmailScreen(email: email.text));

    }catch(e){
      // Stop Loading
      UFullScreenLoader.stopLoading();

      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    }
  }
}