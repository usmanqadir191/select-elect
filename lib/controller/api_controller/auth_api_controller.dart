import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/fcm_notifications.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/repositories/auth_repository.dart';
import 'package:select_elect/utils/util.dart';

class AuthApiController extends GetxController implements GetxService {
  AuthenticationRepository authenticationRepository = AuthenticationRepository();

  ///sign up with email function
  ///
  Future<GeneralResponseModel?> signUpWithEmail(UserLocalModel userModel) async {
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
  Future<GeneralResponseModel?> signUpWithPhone(UserLocalModel userModel) async {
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
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.loginWithEmailRepo(userModel.email!, userModel.password!);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      await Get.find<UserController>().loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel?.data!['user']),
          generalResponseModel?.data!['token']);
      Util.dismiss();
      Get.find<NotificationController>().saveUserDeviceInfoRequest(
          generalResponseModel!.data!['user']['id'],
          await FCMNotifications().getFCMDeviceToken() ?? "");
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
      await Get.find<UserController>().loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel.data!['user']),
          generalResponseModel.data!['token']);
      Util.dismiss();
      Get.find<NotificationController>().saveUserDeviceInfoRequest(
          generalResponseModel.data!['user']['id'],
          await FCMNotifications().getFCMDeviceToken() ?? "");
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
  Future<GeneralResponseModel?> signUpWithGoogle(UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithGoogleRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      await Get.find<UserController>().loginAsUserLocally(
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
  Future<GeneralResponseModel?> isPhoneSignedUp(UserLocalModel userModel) async {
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
  Future<GeneralResponseModel?> loginWithGoogle(UserLocalModel userModel) async {
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.loginWithGoogleRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      await Get.find<UserController>().loginAsUserLocally(
          UserGlobal.fromJson(generalResponseModel?.data!['user']),
          generalResponseModel?.data!['token']);
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
      Get.find<NotificationController>().saveUserDeviceInfoRequest(
          generalResponseModel!.data!['user']['id'],
          await FCMNotifications().getFCMDeviceToken() ?? "");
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
  Future<GeneralResponseModel?> forgotPasswordRequest(UserLocalModel userModel, Uri link) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.forgotPasswordRepo(userModel.email!, link);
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
  Future<GeneralResponseModel?> changePasswordRequest(UserLocalModel userModel) async {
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
  Future<GeneralResponseModel?> resetPasswordRequest(UserLocalModel userModel) async {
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

  ///change password from Account request
  ///
  Future<GeneralResponseModel?> changePasswordFromAccountRequest(UserLocalModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.changePasswordFromAccountRepo(
            Get.find<UserController>().userModel.value.id.toString(), userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().userLocaleModel.value = UserLocalModel();
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.find<AuthenticationController>().update();
      Get.back();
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
}
