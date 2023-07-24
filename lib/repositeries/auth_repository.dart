import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:select_elect/controller/auth_controller.dart';

class AuthenticationRepository {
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
          log("${googleKey.accessToken}");
          log("${googleKey.idToken}");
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
          print(verificationId);
          receivedId = verificationId;
        },
        verificationCompleted: (PhoneAuthCredential phoneAuthCredential) {
          log("in verification completed");
          AuthenticationController().phoneAuthCredential = phoneAuthCredential;
          if (kDebugMode) {
            print(phoneAuthCredential);
          }
          AuthenticationController().update();
        },
        verificationFailed: (FirebaseAuthException error) {
          log("in verification failed");
          print(error.message);
        },
        codeAutoRetrievalTimeout: (String verificationId) {});
    print(receivedId);
    return receivedId;
  }

  ///function to verify phone otp
  ///with firebase
  PhoneAuthCredential? verifyPhoneOTP(String receivedId, String otp) {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: receivedId,
      smsCode: otp,
    );
    return credential;
  }
}
