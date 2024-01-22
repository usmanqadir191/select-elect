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
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/utils/util.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../utils/extra_function.dart';

class AuthenticationRepository extends ApiHelper {
  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  String? id;

  ///signup with email function
  ///
  Future<GeneralResponseModel?> signUpWithEmailRepo(UserLocalModel userModel) async {
    dynamic resultData = await super.post(
        "register", super.getApiUrls()[signUpWithEmail]!, super.defaultHeader, <String, dynamic>{
      "first_name": userModel.firstName,
      "last_name": userModel.lastName,
      "email": userModel.email,
      "password": userModel.password,
    });
    return GeneralResponseModel.fromJson(resultData);
  }

  ///signup with phone number function
  ///
  Future<GeneralResponseModel?> signUpWithPhoneRepo(UserLocalModel userModel) async {
    dynamic resultData = await super.post(
      "register",
      super.getApiUrls()[signUpWithPhone]!,
      super.defaultHeader,
      <String, dynamic>{
        "first_name": userModel.firstName,
        "last_name": userModel.lastName,
        "phone_number": userModel.phone,
      },
    );
    return GeneralResponseModel.fromJson(resultData);
  }

  ///signup with phone number function
  ///
  Future<GeneralResponseModel?> loginWithPhoneNumberRepo(UserLocalModel userModel) async {
    try {
      dynamic resultData = await super.post(
          "login", super.getApiUrls()[loginWithPhone]!, super.defaultHeader, <String, dynamic>{
        "phone_number": userModel.phone,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Register with email function
  ///
  Future<GeneralResponseModel?> signUpWithGoogleRepo(UserLocalModel userModel) async {
    try {
      dynamic resultData = await super.post(
          "register", super.getApiUrls()[signUpWithGoogle]!, super.defaultHeader, <String, dynamic>{
        "signup_by": userModel.signUpBy,
        "first_name": userModel.firstName,
        "last_name": userModel.lastName,
        "email": userModel.email,
        "accessToken": userModel.accessToken,
        "accessId": userModel.accessId,
      });
      Get.find<AuthenticationController>().isSocialSignup.value = false;
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///register with apple id
  ///
  Future<GeneralResponseModel?> signUpWithApple(UserLocalModel userModel) async {
    try {
      Map<String, dynamic> body = {
        "signup_by": userModel.signUpBy,
        "first_name": userModel.firstName,
        "last_name": userModel.lastName,
        "email": userModel.email,
        "accessToken": userModel.accessToken,
        "accessId": userModel.accessId,
      };
      dynamic resultData = await super.post(
          "register with apple", super.getApiUrls()[signUpWithGoogle]!, super.defaultHeader, body);
      Get.find<AuthenticationController>().isSocialSignup.value = false;
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Login with email function
  ///
  Future<GeneralResponseModel?> loginWithEmailRepo(String email, password) async {
    try {
      dynamic resultData = await super.post(
          "login", super.getApiUrls()[loginWithEmail]!, super.defaultHeader, <String, dynamic>{
        "email": email,
        "password": password,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///function to send change password request
  ///
  Future<GeneralResponseModel?> isPhoneRegisteredRepo(UserLocalModel userLocalModel) async {
    try {
      dynamic resultData = await super.post("isPhoneSingedUp", super.getApiUrls()[isPhoneSignedUp]!,
          super.defaultHeader, <String, dynamic>{"phone_number": userLocalModel.phone});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Login with google function
  ///
  Future<GeneralResponseModel?> loginWithGoogleRepo(UserLocalModel userModel) async {
    try {
      dynamic resultData = await super.post(
          "login", super.getApiUrls()[loginWithGoogle]!, super.defaultHeader, <String, dynamic>{
        "login_by": "google",
        "email": userModel.email,
        "accessToken": userModel.accessToken,
        "access_id": userModel.accessId,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///Login with apple function
  ///
  Future<GeneralResponseModel?> loginWithAppleRepo(
      String name, String email, String identityToken) async {
    try {
      dynamic resultData = await super.post("login with apple", super.getApiUrls()[appleLogin]!,
          super.defaultHeader, <String, dynamic>{
        "name": name.trim().isNotEmpty ? name : "User Name",
        "email": email,
        "identity_token": identityToken,
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///function to send forgot password request
  ///
  Future<GeneralResponseModel?> forgotPasswordRepo(String email, Uri link) async {
    try {
      dynamic resultData = await super.post("forgot", super.getApiUrls()[forgotPassword]!,
          super.defaultHeader, <String, dynamic>{"email": email, "app_link": link.toString()});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  ///function to send change password request
  ///
  Future<GeneralResponseModel?> changePasswordRepo(UserLocalModel userLocalModel) async {
    try {
      dynamic resultData = await super.post(
          "change", super.getApiUrls()[changePassword]!, super.defaultHeader, <String, dynamic>{
        "email": userLocalModel.email,
        "current_password": userLocalModel.currentPassword,
        "new_password": userLocalModel.password
      });
      GeneralResponseModel.fromJson(resultData);
      return resultData;
    } catch (e) {
      return null;
    }
  }

  ///apple login
  ///
  Future<GeneralResponseModel?> signInWithApple(String name, String email, String token) async {
    try {
      dynamic resultData = await super.post(
          "apple login",
          super.getApiUrls()[appleLogin]!,
          super.defaultHeader,
          <String, dynamic>{"name": name, "email": email, "identity_token": token});
      GeneralResponseModel.fromJson(resultData);
      return resultData;
    } catch (e) {
      return null;
    }
  }

  ///function to send reset password request
  ///
  Future<GeneralResponseModel?> resetPasswordRepo(UserLocalModel userLocalModel) async {
    try {
      dynamic resultData = await super.post("reset password", super.getApiUrls()[resetPassword]!,
          super.defaultHeader, <String, dynamic>{
        "email": userLocalModel.email,
        "password": userLocalModel.password,
        "confirm_password": userLocalModel.confirmPassword
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  Future<GeneralResponseModel?> changePasswordFromAccountRepo(
      String userId, UserLocalModel userLocalModel) async {
    try {
      dynamic resultData = await super.post("reset password", super.getApiUrls()[changePassword]!,
          super.defaultHeader, <String, dynamic>{
        "user_id": userId,
        "current_password": userLocalModel.currentPassword,
        "new_password": userLocalModel.password
      });
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      return null;
    }
  }

  ///sign in with apple
  Future<UserLocalModel?> appleAuthenticator() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ]);
      log("credential authorizationCode=> ${credential.authorizationCode}");
      log("credential email=> ${credential.email}");
      log("credential email=> ${credential.email}");
      log("credential userIdentifier=> ${credential.userIdentifier}");
      log("credential givenName=> ${credential.givenName}");
      log("credential givenName=> ${credential.givenName}");
      log("credential familyName=> ${credential.familyName}");
      log("credential identityToken=> ${credential.identityToken}");
      log("credential state=> ${credential.state}");
      final authCredential = OAuthProvider("apple.com")
          .addScope(AppleIDAuthorizationScopes.email.name)
          .addScope(AppleIDAuthorizationScopes.fullName.name)
          .credential(idToken: credential.identityToken, accessToken: credential.authorizationCode);
      final user = await FirebaseAuth.instance.signInWithCredential(authCredential);
      if (user.user != null) {
        return UserLocalModel(
            firstName: credential.givenName,
            lastName: credential.familyName,
            email: user.user?.email,
            accessToken: credential.identityToken);
      } else {
        return null;
      }
    } catch (e) {
      log("in exception => ${e.toString()}");
      if (kDebugMode) {
        print(e.toString());
      }
      return null;
    }
  }

  ///send OTP to phone number
  ///
  Future<String?> sendOTPToPhone(String phoneNumber,
      {bool? isLogin = false, bool? isResend = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    String receivedId = "";
    await firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        codeSent: (String verificationId, int? resendToken) {
          receivedId = verificationId;
          id = verificationId;
          Util.showToast("${AppTexts.verificationCodeSent} $phoneNumber");
          Util.dismiss();
          if (isResend!) {
          } else {
            Get.toNamed(routeOTP, arguments: isLogin);
          }
        },
        verificationCompleted: (PhoneAuthCredential phoneAuthCredential) {
          log("in verification completed");
          Util.dismiss();
          AuthenticationController().update();
        },
        verificationFailed: (FirebaseAuthException e) {
          if (e.code == 'invalid-phone-number') {
            Util.showErrorSnackBar(AppTexts.invalidPhoneNumber);
          } else if (e.code == "too-many-requests") {
            Util.showErrorSnackBar(AppTexts.toManyAttempts);
          } else if (e.code == "code-expired") {
            Util.showErrorSnackBar(AppTexts.codeExpired);
          } else {
            Util.showErrorSnackBar(e.message ?? AppTexts.tryAgain);
          }
          Util.dismiss();
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          Util.dismiss();
        });
    if (kDebugMode) {
      print(receivedId);
    }
    return receivedId;
  }

  ///function to verify phone otp
  ///with firebase
  Future<bool?> verifyPhoneOTP(String receivedId, String otp, {bool? isLogin}) async {
    Util.showLoading(AppTexts.verifying);
    try {
      bool? result = await firebaseAuth
          .signInWithCredential(PhoneAuthProvider.credential(
        verificationId: id!,
        smsCode: otp,
      ))
          .then((value) {
        Util.dismiss();
        if (value.user != null) {
          firebaseAuth.signOut();
          return true;
        } else {
          Util.dismiss();
          Util.showErrorSnackBar('Verification failed');
          return false;
        }
      });
      Util.dismiss();
      return result;
    } catch (e) {
      Util.dismiss();
      Util.showErrorSnackBar('Verification failed');
      return false;
    }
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
          List<String>? names =
              splitFullNameToFirstAndLastName(result.displayName ?? "", isSplitOnly: true);
          return UserLocalModel(
            signUpBy: "google",
            email: result.email,
            accessId: result.id,
            accessToken: googleKey.accessToken,
            imagePath: result.photoUrl,
            firstName: names?[0],
            lastName: (names?.length ?? 0) > 1 ? names![1] : null,
          );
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
