import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/repositories/auth_repository.dart';
import 'package:select_elect/utils/util.dart';

class AuthApiController extends GetxController implements GetxService {
  RxBool isLoading = false.obs;
  RxBool isLogin = false.obs;
  RxBool isGuest = false.obs;
  RxString token = "".obs;
  File? profileImage;
  File? coverImage;
  Rx<UserGlobal> userModel = UserGlobal().obs;
  AuthenticationRepository authenticationRepository =
      AuthenticationRepository();

  updateIsGuest(bool value) {
    isGuest.value = value;
    update();
  }

  ///sign up with email function
  ///
  Future<GeneralResponseModel?> signUpWithEmail(
      UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithEmailRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.find<AuthenticationController>().resetUserLocalModel();
      Get.back();
      Get.toNamed(routeLogin);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///sign up with phone function
  ///
  Future<GeneralResponseModel?> signUpWithPhone(
      UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithPhoneRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.dismiss();
      Get.back();
      Get.offAllNamed(routeLogin);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///login with email function
  ///
  Future<GeneralResponseModel?> loginWithEmail(UserLocalModel userModel) async {
    Util.showLoading(AppTexts.verifying);
    GeneralResponseModel? generalResponseModel = await authenticationRepository
        .loginWithEmailRepo(userModel.email!, userModel.password!);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      await loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel?.data!['user']),
          generalResponseModel?.data!['token']);
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///login with phone function
  ///
  Future<GeneralResponseModel?> loginWithPhone(UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.loginWithPhoneNumberRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.showToast(generalResponseModel!.status!.message!);
      await loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel.data!['user']),
          generalResponseModel.data!['token']);
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///sign up with google
  ///
  Future<GeneralResponseModel?> signUpWithGoogle(
      UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithGoogleRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      await loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel.data!['user']),
          generalResponseModel.data!['token']);
      Util.dismiss();
      Get.find<AuthenticationController>().resetUserLocalModel();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///change password request
  ///
  Future<GeneralResponseModel?> isPhoneSignedUp(
      UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.isPhoneRegisteredRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      return generalResponseModel;
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
      return generalResponseModel;
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
      return null;
    }
  }

  ///login with google
  ///
  Future<GeneralResponseModel?> loginWithGoogle(
      UserLocalModel userModel) async {
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.loginWithGoogleRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      await loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel?.data!['user']),
          generalResponseModel?.data!['token']);
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
      return generalResponseModel;
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///forgot password request
  ///
  Future<GeneralResponseModel?> forgotPasswordRequest(
      UserLocalModel userModel, Uri link) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel = await authenticationRepository
        .forgotPasswordRepo(userModel.email!, link);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(
          "${generalResponseModel!.status!.message!}, Please open the link on mobile device");
      Util.dismiss();
      Get.find<AuthenticationController>().resetUserLocalModel();
      Get.toNamed(routeLogin);
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///change password request
  ///
  Future<GeneralResponseModel?> changePasswordRequest(
      UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.changePasswordRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.find<AuthenticationController>().resetUserLocalModel();
      Get.toNamed(routeLogin);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///reset password request
  ///
  Future<GeneralResponseModel?> resetPasswordRequest(
      UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.resetPasswordRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.find<AuthenticationController>().resetUserLocalModel();
      Get.offAllNamed(routeSplash);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  updateLocalValues(
    UserGlobal userModel,
    String tempToken,
  ) {
    token.value = tempToken;
    changeUserModel(userModel);
  }

  Future<void> loginAsUserLocally(
    UserGlobal userModel,
    String tempToken,
  ) async {
    if (kDebugMode) {
      print("userModel.toJson()");
      print(userModel.toJson());
    }
    await saveLoginUserInHive(userModel, tempToken);

    isLogin.value = true;
    isGuest.value = false;
    updateLocalValues(userModel, tempToken);
    update();
  }

  Future<void> saveLoginUserInHive(
    UserGlobal userGlobal,
    String tempToken,
  ) async {
    final userModelBox = Boxes.getUserModel();
    final isLoginBox = Boxes.getIsLogin();
    final isGuestBox = Boxes.getIsGuest();
    final tokenBox = Boxes.getToken();

    await userModelBox.put(AppTexts.hiveUserModel, userGlobal);
    await isLoginBox.put(AppTexts.hiveIsLogin, true);
    await isGuestBox.put(AppTexts.hiveIsGuest, false);
    await tokenBox.put(AppTexts.hiveToken, tempToken);
  }

  Future<void> saveInfoInHive(UserGlobal userModel) async {
    final userModelBox = Boxes.getUserModel();
    final isLoginBox = Boxes.getIsLogin();
    final isGuestBox = Boxes.getIsGuest();
    await userModelBox.put(AppTexts.hiveUserModel, userModel);
    await isLoginBox.put(AppTexts.hiveIsLogin, true);
    await isGuestBox.put(AppTexts.hiveIsGuest, false);
  }

  Future<void> saveLoginGuestInHive() async {
    final userModelBox = Boxes.getUserModel();
    final isLoginBox = Boxes.getIsLogin();
    final isGuestBox = Boxes.getIsGuest();
    final tokenBox = Boxes.getToken();

    await userModelBox.put(AppTexts.hiveUserModel, UserGlobal());
    await isLoginBox.put(AppTexts.hiveIsLogin, false);
    await isGuestBox.put(AppTexts.hiveIsGuest, true);
    await tokenBox.put(AppTexts.hiveToken, "");
  }

  Future<void> logoutLocally() async {
    final userModelBox = Boxes.getUserModel();
    final isLoginBox = Boxes.getIsLogin();
    final isGuestBox = Boxes.getIsGuest();
    final tokenBox = Boxes.getToken();

    await userModelBox.put(AppTexts.hiveUserModel, UserGlobal());
    await isLoginBox.put(AppTexts.hiveIsLogin, false);
    await isGuestBox.put(AppTexts.hiveIsGuest, false);
    await tokenBox.put(AppTexts.hiveToken, "");

    isLogin.value = false;
    isGuest.value = false;
    token.value = "";
    Get.back();
    Util.dismiss();
    Get.offAllNamed(routeSplash);
    changeUserModel(UserGlobal());
    update();
  }

  updateIsLoading(bool newValue) {
    isLoading.value = newValue;
    update();
  }

  void changeIsLogin(bool value) {
    isLogin.value = value;
    update();
  }

  void changeIsGuest(bool value) {
    isGuest.value = value;
    update();
  }

  void changeToken(String value) {
    token.value = value;
    update();
  }

  void changeUserModel(UserGlobal tempUserModel) {
    userModel.value = tempUserModel;
    update();
  }

  ///change cover picture on tap
  ///
  pickCoverPicture() {
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false)
          .then((value) {
        if (value != null) {
          coverImage = File(value[0].path);

          ///TODO of upload profile or cover pic
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false)
          .then((value) {
        if (value != null) {
          coverImage = File(value[0].path);

          ///TODO of add cover pic
        }
        Get.back();
        return null;
      });
    });
  }

  ///change profile picture on tap
  ///
  pickProfilePicture() {
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false)
          .then((value) {
        if (value != null) {
          profileImage = File(value[0].path);

          ///TODO of upload cover pic
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false)
          .then((value) {
        if (value != null) {
          profileImage = File(value[0].path);

          ///TODO of upload profile pic
        }
        Get.back();
        return null;
      });
    });
  }
}
