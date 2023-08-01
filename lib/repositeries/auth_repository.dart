import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_model.dart';
import 'package:select_elect/utils/util.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthenticationRepository extends ApiHelper {
  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  ///sign in with google function
  ///
  static Future<String?> signInWithGoogle() async {
    await _googleSignIn.signOut();
    await _googleSignIn.signIn().then((result) async {
      if (result != null) {
        log('------------ User Name -----------');
        log('${result.displayName}');
        log('------------ Email -----------');
        log(result.email);
        log('---------------ID-------------');
        log(result.id);
        if (kDebugMode) {
          print(result);
        }
        await result.authentication.then((googleKey) async {
          log("in authenticity");
          log("access token => ${googleKey.accessToken}");
          log("id token => ${googleKey.idToken}");
          return result.id;
        }).catchError((authError) {
          log('-------------- Authentication Error ----------');
          log('$authError');
          return null;
        });
      }
    }).catchError((error) {
      log('-------------- Google SignIn Error ----------');
      log('$error');
      return null;
    });
    return null;
  }

  ///sign in with apple
  signInWithApple() async {
    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    print(credential);

    // Now send the credential (especially `credential.authorizationCode`) to your server to create a session
    // after they have been validated with Apple (see `Integration` section for more information on how to do this)
  }

  ///send OTP to phone number
  ///
  Future<String?> sendOTPToPhone(String phoneNumber) async {
    String receivedId = "";
    await firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        codeSent: (String verificationId, int? resendToken) {
          receivedId = verificationId;
          Util.showToast(AppTexts.verificationCodeSent);
          Get.toNamed(routeOTP);
        },
        verificationCompleted: (PhoneAuthCredential phoneAuthCredential) {
          log("in verification completed");
          if (kDebugMode) {
            print(phoneAuthCredential);
          }
          User? user = FirebaseAuth.instance.currentUser;
          if (kDebugMode) {
            print(user?.getIdToken());
          }
          Util.showToast(AppTexts.phoneVerified);
          AuthenticationController().update();
        },
        verificationFailed: (FirebaseAuthException error) {
          log("in verification failed");
          if (kDebugMode) {
            print(error.message);
          }
          Util.showToast(error.message ?? AppTexts.verificationFailed);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          Util.showToast("Code retrieval timeout");
        });
    if (kDebugMode) {
      print(receivedId);
    }
    return receivedId;
  }

  ///function to verify phone otp
  ///with firebase
  PhoneAuthCredential? verifyPhoneOTP(String receivedId, String otp) {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: receivedId,
      smsCode: otp,
    );
    if (kDebugMode) {
      print("--------Auth Credentials-----------");
      print(credential.asMap());
    }
    return credential;
  }

  ///Register with email function
  ///
  Future<GeneralResponseModel?> signUpWithEmailRepo(UserModel userModel) async {
    dynamic resultData = await super.post(
        "register",
        super.getApiUrls()[signUpWithEmail]!,
        super.defaultHeader, <String, dynamic>{
      "first_name": userModel.firstName,
      "last_name": userModel.lastName,
      "email": userModel.email,
      "password": userModel.password,
    });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///Login with email function
  ///
  Future<dynamic> loginWithEmailRepo(
      String phone, String name, String email, password) async {
    dynamic resultData = await super.post(
        "login",
        super.getApiUrls()[signUpWithEmail]!,
        super.defaultHeader, <String, dynamic>{
      "email": name,
      "password": password,
    });
    log(resultData.toString());
    return resultData;
  }

  ///Login with google function
  ///
  Future<dynamic> loginWithGoogleRepo(
      String phone, String name, String email, password) async {
    dynamic resultData = await super.post(
        "login",
        super.getApiUrls()[signUpWithEmail]!,
        super.defaultHeader, <String, dynamic>{
      "email": name,
      "password": password,
    });
    log(resultData.toString());
    return resultData;
  }

  ///Login with apple function
  ///
  Future<dynamic> loginWithAppleRepo(
      String phone, String name, String email, password) async {
    dynamic resultData = await super.post(
        "login",
        super.getApiUrls()[signUpWithEmail]!,
        super.defaultHeader, <String, dynamic>{
      "email": name,
      "password": password,
    });
    log(resultData.toString());
    return resultData;
  }
}
