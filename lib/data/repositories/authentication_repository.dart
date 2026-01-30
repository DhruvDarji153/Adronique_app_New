import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_app/data/repositories/user/user_repository.dart';
import 'package:my_app/features/authentication/screens/login/login.dart';
import 'package:my_app/features/authentication/screens/onboarding/onboarding.dart';
import 'package:my_app/features/authentication/screens/signup/verify_email.dart';
import 'package:my_app/features/personalization/controllers/user_controller.dart';
import 'package:my_app/navigation_menu.dart';
import 'package:my_app/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:my_app/utils/exceptions/firebase_exceptions.dart';
import 'package:my_app/utils/exceptions/platform_exceptions.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();


  final localStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  @override
  void onReady() {
    FlutterNativeSplash.remove();

    screenRedirect();

  }

  Future<void> screenRedirect() async{

    final user = _auth.currentUser;
    if(user != null){

      // check if user is verified
      if(user.emailVerified){

        // if verify so redirect navigation
        Get.offAll(() => NavigationMenu());

        // Initialize user specific box for refrence wishlist
        await GetStorage.init(user.uid);
      } else{

        // if not verify  go to verify email screen
        Get.offAll(() => VerifyEmailScreen(email: user.email));
      }
    } else{
      // write first name null
      localStorage.writeIfNull('isFirstTime', true);

      // check user is first time
      localStorage.read('isFirstTime') != true ? Get.to(() => LoginScreen()) : Get.to(() => OnboardingScreen());
    }


  }

  /// authentication user and email password
  Future<UserCredential> registerUser(String email, String password) async{
    try{

    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    return userCredential;
    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// authentication user email - password for signin
  Future<UserCredential> loginWithEmailAndPassword(String email, String password) async{
    try{

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Google Authentication
  Future<UserCredential> signInWithGoogle() async{
    try{

      // Show Popup Google Account
      final GoogleSignInAccount? googleAccount= await GoogleSignIn().signIn();

      final GoogleSignInAuthentication? googleAuth = await googleAccount?.authentication;

      // Create credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth?.idToken,
        accessToken: googleAuth?.accessToken
      );

      // Sign In using google credential
      UserCredential userCredential = await _auth.signInWithCredential(credential);

      return userCredential;

    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// E-mail verification link send to the user
  Future<void> sendEmailVerification() async{
    try{
     await _auth.currentUser?.sendEmailVerification();
    }on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  ///  Forget Password link and reset link send to the user
  Future<void> sendPasswordResetEmail(String email) async{
    try{

      await _auth.sendPasswordResetEmail(email: email);

    }on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  ///  Forget Password link and reset link send to the user
  Future<void> reAuthenticateUserWithEmailAndPassword(String email, String password) async{
    try{

      AuthCredential credential = EmailAuthProvider.credential(email: email, password: password);

      await currentUser!.reauthenticateWithCredential(credential);

    }on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Logout functionality and button
  Future<void> logout() async{
    try{
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
      Get.offAll(() => LoginScreen());
    }on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Delete User Account
  Future<void> deleteAccount() async{
    try{
      // Delete User Record
      await UserRepository.instance.removeUserRecord(currentUser!.uid);

      // Remove Profile from cloudinary
      String publicId = UserController.instance.user.value.publicId;
      if(publicId.isNotEmpty){
        UserRepository.instance.deleteProfilePicture(publicId);
      }
      await _auth.currentUser?.delete();

    }on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }
}
