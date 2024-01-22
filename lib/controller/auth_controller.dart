import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/repositories/auth_repository.dart';
import '../helpers/enums.dart';

class AuthenticationController extends GetxController implements GetxService {
  Rx<UserLocalModel> userLocaleModel = UserLocalModel().obs;

  AuthenticationRepository authenticationRepository = AuthenticationRepository();

  int baseUrlShiftingCounter = 0;
  RxBool isEmailSelected = true.obs;
  RxBool isSocialSignup = false.obs;
  RxBool showPassword = false.obs;
  RxString connectedWith = AppTexts.connectedWithGoogle.obs;
  RxBool showConfirmPassword = false.obs;
  String? phoneReceivedId;
  PhoneAuthCredential? phoneAuthCredential;
  RxBool isVerified = false.obs;

  @override
  Future<void> onInit() async {
    //  await getCurrentPosition();
    super.onInit();
  }

  ///update baseURLShiftingCounterValue
  ///
  updateBaseUrlShiftingCounter() {
    if (baseUrlShiftingCounter < 10) {
      baseUrlShiftingCounter += 1;
    }
    if (baseUrlShiftingCounter == 10) {
      ApiHelper().updateBaseUrl(ApiHelper().devBaseURL);
      ApiHelper().updateImagesBaseUrl(ApiHelper().imagesDevBaseURL);
      Get.offAllNamed(routeSplash);
    }
    update();
  }

  ///update user locale model
  ///
  updateUserLocaleModel(String? value, UserDataEnums typeEnum) {
    log("in update user data => $value");
    if (typeEnum == UserDataEnums.email) {
      userLocaleModel.value.email = value;
    } else if (typeEnum == UserDataEnums.fName) {
      userLocaleModel.value.firstName = value;
    } else if (typeEnum == UserDataEnums.lName) {
      userLocaleModel.value.lastName = value;
    } else if (typeEnum == UserDataEnums.password) {
      userLocaleModel.value.password = value;
    } else if (typeEnum == UserDataEnums.confirmPassword) {
      userLocaleModel.value.confirmPassword = value;
    } else if (typeEnum == UserDataEnums.phone) {
      userLocaleModel.value.phone = value;
    } else if (typeEnum == UserDataEnums.currentPassword) {
      userLocaleModel.value.currentPassword = value;
    }
    update();
  }

  ///check change password button state
  isChangePasswordButtonActive() {
    if ((userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.password?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.confirmPassword?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check login with email button state
  isEmailLoginButtonActive() {
    if ((userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.password?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check signup with email button state
  isEmailSignUpButtonActive() {
    if ((userLocaleModel.value.firstName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.lastName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.password?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.isTermsChecked == true) &&
        (userLocaleModel.value.isAgeFactorChecked == true)) {
      return true;
    } else {
      false;
    }
  }

  ///check social signup  button state
  isSocialSignUpButtonActive() {
    if ((userLocaleModel.value.firstName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.lastName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.email?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.isTermsChecked == true) &&
        (userLocaleModel.value.isAgeFactorChecked == true)) {
      return true;
    } else {
      false;
    }
  }

  ///check signup with phone button state
  isPhoneSignUpButtonActive() {
    if ((userLocaleModel.value.firstName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.lastName?.trim().isNotEmpty ?? false) &&
        (userLocaleModel.value.isAgeFactorChecked == true) &&
        (userLocaleModel.value.isTermsChecked == true) &&
        (userLocaleModel.value.phone?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///check login with phone button state
  isPhoneLoginButtonActive() {
    if ((userLocaleModel.value.phone?.trim().isNotEmpty ?? false)) {
      return true;
    } else {
      false;
    }
  }

  ///toggle age factor button state
  toggleAgeFactorCheck() {
    userLocaleModel.value.isAgeFactorChecked = !userLocaleModel.value.isAgeFactorChecked!;
    update();
  }

  ///toggle terms and conditions button state
  toggleTermsChecked() {
    userLocaleModel.value.isTermsChecked = !userLocaleModel.value.isTermsChecked!;
    update();
  }

  ///function to toggle
  ///password visibility icon state
  checkPasswordEyeIconVisibility() {
    if (userLocaleModel.value.password?.isNotEmpty ?? false) {
      return true;
    } else {
      return false;
    }
  }

  checkCurrentPasswordEyeIconVisibility() {
    if (userLocaleModel.value.currentPassword?.isNotEmpty ?? false) {
      return true;
    } else {
      return false;
    }
  }

  ///function to toggle
  ///confirm password visibility icon state
  checkConfirmPasswordEyeIconVisibility() {
    if (userLocaleModel.value.confirmPassword != null &&
        (userLocaleModel.value.confirmPassword?.isNotEmpty ?? false)) {
      return true;
    } else {
      return false;
    }
  }

  ///toggle password visibility function
  ///
  togglePasswordVisibility() {
    if (showPassword.value == true) {
      showPassword.value = false;
    } else {
      showPassword.value = true;
    }
    update();
  }

  ///toggle confirm password visibility function
  ///
  toggleConfirmPasswordVisibility() {
    if (showConfirmPassword.value == true) {
      showConfirmPassword.value = false;
    } else {
      showConfirmPassword.value = true;
    }
    update();
  }

  ///check password visibility
  ///
  passwordVisibilityState() {
    return showPassword.value;
  }

  ///check confirm password visibility
  ///
  confirmPasswordPasswordVisibilityState() {
    return showConfirmPassword.value;
  }

  ///googleAuthSignIn
  ///
  Future<UserLocalModel?> googleAuthSignIn() async {
    UserLocalModel? userModel = await AuthenticationRepository.googleAuthenticator();
    if (userModel != null) {
      connectedWith.value = AppTexts.connectedWithGoogle;
      isSocialSignup.value = true;
      userLocaleModel.value = userModel;
    }
    update();
    return userModel;
  }

  ///googleAuthSignIn
  ///
  Future<UserLocalModel?> appleSignIn() async {
    UserLocalModel? userModel = await AuthenticationRepository().appleAuthenticator();
    if (userModel != null) {
      connectedWith.value = AppTexts.connectedWithApple;
      isSocialSignup.value = true;
      userLocaleModel.value = userModel;
      Get.find<AuthenticationController>().isSocialSignup.value = true;
      userLocaleModel.value.signUpBy = "apple";
      GeneralResponseModel? response =
          await Get.find<AuthApiController>().loginWithApple(userModel);
      if (response?.status?.code == "400") {
        Get.toNamed(routeSignUp);
      }
      return userModel;
    }
    update();
    return null;
  }

  ///send otp to phone
  sendOTPToPhone(String phoneNumber, {bool? isLogin = false, bool? isResend = false}) async {
    phoneReceivedId = await authenticationRepository.sendOTPToPhone(phoneNumber,
        isLogin: isLogin, isResend: isResend);
    update();
  }

  ///function to verify Phone Number with firebase
  ///
  verifyPhoneNumber(String otp, {bool? isLogin = false}) async {
    isVerified.value =
        await authenticationRepository.verifyPhoneOTP(phoneReceivedId!, otp) ?? false;
    if (isVerified.isTrue) {
      if (isLogin!) {
        Get.find<AuthApiController>().loginWithPhone(userLocaleModel.value);
      } else {
        Get.find<AuthApiController>().signUpWithPhone(userLocaleModel.value);
      }
    }
    if (kDebugMode) {
      print(phoneAuthCredential);
    }
    update();
  }

  ///reset local user model
  ///
  resetUserLocalModel() {
    userLocaleModel.value = UserLocalModel();
    update();
  }
}
