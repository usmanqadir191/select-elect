import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/utils/util.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthenticationRepository extends ApiHelper {
  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  ///signup with email function
  ///
  Future<GeneralResponseModel?> signUpWithEmailRepo(
      UserLocalModel userModel) async {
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

  ///signup with phone number function
  ///
  Future<GeneralResponseModel?> signUpWithPhoneRepo(
      UserLocalModel userModel) async {
    dynamic resultData = await super.post(
        "register",
        super.getApiUrls()[signUpWithPhone]!,
        super.defaultHeader, <String, dynamic>{
      "first_name": userModel.firstName,
      "last_name": userModel.lastName,
      "phone_number": userModel.phone,
    });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///signup with phone number function
  ///
  Future<GeneralResponseModel?> loginWithPhoneNumberRepo(
      UserLocalModel userModel) async {
    try {
      dynamic resultData = await super.post(
          "login",
          super.getApiUrls()[loginWithPhone]!,
          super.defaultHeader, <String, dynamic>{
        "phone_number": userModel.phone,
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Register with email function
  ///
  Future<GeneralResponseModel?> signUpWithGoogleRepo(
      UserLocalModel userModel) async {
    try {
      dynamic resultData = await super.post(
          "register",
          super.getApiUrls()[signUpWithGoogle]!,
          super.defaultHeader, <String, dynamic>{
        "signup_by": userModel.signUpBy,
        "first_name": userModel.firstName,
        "last_name": userModel.lastName,
        "email": userModel.email,
        "accessToken": userModel.accessToken,
        "accessId": userModel.accessId,
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Login with email function
  ///
  Future<GeneralResponseModel?> loginWithEmailRepo(
      String email, password) async {
    try {
      dynamic resultData = await super.post(
          "login",
          super.getApiUrls()[loginWithEmail]!,
          super.defaultHeader, <String, dynamic>{
        "email": email,
        "password": password,
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Login with google function
  ///
  Future<GeneralResponseModel?> loginWithGoogleRepo(
      UserLocalModel userModel) async {
    try {
      dynamic resultData = await super.post(
          "login",
          super.getApiUrls()[loginWithGoogle]!,
          super.defaultHeader, <String, dynamic>{
        "login_by": "google",
        "email": userModel.email,
        "accessToken": userModel.accessToken,
        "access_id": userModel.accessId,
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Login with apple function
  ///
  Future<dynamic> loginWithAppleRepo(
      String phone, String name, String email, password) async {
    try {
      dynamic resultData = await super.post(
          "login",
          super.getApiUrls()[signUpWithEmail]!,
          super.defaultHeader, <String, dynamic>{
        "email": name,
        "password": password,
      });
      log(resultData.toString());
      return resultData;
    } catch (e) {
      return null;
    }
  }

  ///sign in with apple
  appleAuthenticator() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      if (kDebugMode) {
        print(credential);
      }
    } catch (e) {
      return null;
    }

    // Now send the credential (especially `credential.authorizationCode`) to your server to create a session
    // after they have been validated with Apple (see `Integration` section for more information on how to do this)
  }

  ///send OTP to phone number
  ///
  Future<String?> sendOTPToPhone(String phoneNumber) async {
    Util.showLoading(AppTexts.pleaseWait);
    String receivedId = "";
    await firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        codeSent: (String verificationId, int? resendToken) {
          receivedId = verificationId;
          Util.showToast(AppTexts.verificationCodeSent);
          Util.dismiss();
          Get.toNamed(routeOTP);
        },
        verificationCompleted: (PhoneAuthCredential phoneAuthCredential) {
          log("in verification completed");
          Get.find<AuthApiController>().signUpWithPhone(
              Get.find<AuthenticationController>().userLocaleModel.value);
          Util.showToast(AppTexts.phoneVerified);
          Util.dismiss();
          AuthenticationController().update();
        },
        verificationFailed: (FirebaseAuthException e) {
          if (e.code == 'invalid-phone-number') {
            Util.showErrorSnackBar('The provided phone number is not valid.');
          } else if (e.code == "too-many-requests") {
            Util.showErrorSnackBar('Too many requests, Please try later');
          } else if (e.code == "code-expired") {
            Util.showErrorSnackBar(
                "The SMS code has expired. Please re-send the verification code to try again.");
          } else {
            Util.showErrorSnackBar(
                e.message ?? "Something went wrong, Please Try again");
          }
          Util.dismiss();
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          Util.dismiss();
          Util.showToast("Code retrieval timeout");
        });
    if (kDebugMode) {
      print(receivedId);
    }
    return receivedId;
  }

  ///function to verify phone otp
  ///with firebase
  Future<bool?> verifyPhoneOTP(String receivedId, String otp) async {
    Util.showLoading(AppTexts.verifying);
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: receivedId,
      smsCode: otp,
    );
    bool? result =
        await firebaseAuth.signInWithCredential(credential).then((value) {
      Util.dismiss();
      if (value.user != null) {
        Util.showErrorSnackBar('OTP successfully confirmed');
        return true;
      } else {
        Util.dismiss();
        Util.showErrorSnackBar('Verification failed');
        return false;
      }
    });

    Util.dismiss();
    return result;
  }

  ///sign in with google function
  ///
  static Future<UserLocalModel?> googleAuthenticator() async {
    await _googleSignIn.signOut();
    return await _googleSignIn.signIn().then((result) async {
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
        return await result.authentication.then((googleKey) async {
          log("in authenticity");
          log("access token => ${googleKey.accessToken}");
          log("id token => ${googleKey.idToken}");
          return UserLocalModel(
              signUpBy: "google",
              email: result.email,
              accessId: result.id,
              accessToken: googleKey.accessToken,
              firstName: result.displayName);
        }).catchError((authError) {
          log('-------------- Authentication Error ----------');
          log('$authError');
          // ignore: invalid_return_type_for_catch_error
          return null;
        });
      }
    }).catchError((error) {
      log('-------------- Google SignIn Error ----------');
      log('$error');
      return null;
    });
  }
}
