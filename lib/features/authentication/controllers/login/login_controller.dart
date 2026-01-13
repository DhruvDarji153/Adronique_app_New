import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';
import 'package:my_app/utils/constants/keys.dart';
import 'package:my_app/utils/helpers/network_manager.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class LoginController extends GetxController{
  static LoginController get instance => Get.find();


  /// Variables
  final _userController = Get.put(UserController());
  final email = TextEditingController();
  final password = TextEditingController();
  RxBool isPasswordVisible = false.obs;
  RxBool rememberMe = false.obs;
  final loginFormKey = GlobalKey<FormState>();
  final localStorage = GetStorage();


  @override
  void onInit() {
    email.text = localStorage.read(UKeys.rememberMeEmail) ?? '';
    password.text = localStorage.read(UKeys.rememberMePassword) ?? '';
    super.onInit();
  }

  /// Function to login the user with email and password
  Future<void> loginWithEmailAndPassword() async{
    try{

      // Start Loading
      UFullScreenLoader.openLoadingDialog('Loading You in...', 'assets/animations/loading.json');

      // check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      // form validation
      if(!loginFormKey.currentState!.validate()){
       UFullScreenLoader.stopLoading();
       return;
      }

      // save data if remember is checked or true
      if(rememberMe.value){
        localStorage.write(UKeys.rememberMeEmail, email.text.trim());
        localStorage.write(UKeys.rememberMePassword, password.text.trim());
      }

      // login user with email and password
      await AuthenticationRepository.instance.loginWithEmailAndPassword(email.text.trim(), password.text.trim());

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Redirect another Screen
      AuthenticationRepository.instance.screenRedirect();

    } catch(e){
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Login Failed', message: e.toString());
    }
  }

  /// Google Sign in Authentication
  Future<void> googleSignIn() async{
    try{

      // Start Loading
      UFullScreenLoader.openLoadingDialog('Logging Yoy in...', 'assets/animations/loading.json');

      // Check Internet Connection
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      // Google Authentication
      UserCredential userCredential = await AuthenticationRepository.instance.signInWithGoogle();

      // Save User
      await _userController.saveUserRecord(userCredential);

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Error Snack-bar
      USnackBarHelpers.errorSnackBar(
          title: 'Login Failed', message: e.toString());
    }
  }
}