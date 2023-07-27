import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/utils/util.dart';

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
  Future<dynamic> registerWithEmailRepo(
      String phone, String name, String email, password) async {
    dynamic resultData = await super.post("register",
        super.getApiUrls()[kRegister]!, super.defaultHeader, <String, dynamic>{
      "first_name": name,
      "last_name": phone,
      "email": email,
      "password": password,
    });
    log(resultData.toString());
    return resultData;
  }

  ///Login with email function
  ///
  Future<dynamic> loginWithEmailRepo(
      String phone, String name, String email, password) async {
    dynamic resultData = await super.post("login",
        super.getApiUrls()[kRegister]!, super.defaultHeader, <String, dynamic>{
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
    dynamic resultData = await super.post("login",
        super.getApiUrls()[kRegister]!, super.defaultHeader, <String, dynamic>{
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
    dynamic resultData = await super.post("login",
        super.getApiUrls()[kRegister]!, super.defaultHeader, <String, dynamic>{
      "email": name,
      "password": password,
    });
    log(resultData.toString());
    return resultData;
  }
}
