import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_model.dart';
import 'package:select_elect/repositories/auth_repository.dart';
import 'package:select_elect/utils/util.dart';

class AuthApiController extends GetxController implements GetxService {
  RxBool isGuest = true.obs;
  RxBool isLogin = false.obs;
  RxBool isLoading = false.obs;
  AuthenticationRepository authenticationRepository =
      AuthenticationRepository();

  updateIsGuest(bool value) {
    isGuest.value = value;
    update();
  }

  ///sign up with email function
  ///
  Future<GeneralResponseModel?> signUpWithEmail(UserModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithEmailRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.find<AuthenticationController>().resetUserLocalModel();
      Get.toNamed(routeLogin);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
      Util.showLoading(AppTexts.pleaseWait);
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showLoading(AppTexts.pleaseWait);
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///sign up with phone function
  ///
  Future<GeneralResponseModel?> signUpWithPhone(UserModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithPhoneRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.dismiss();
      Get.offAllNamed(routeLogin);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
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
  Future<GeneralResponseModel?> loginWithEmail(UserModel userModel) async {
    Util.showLoading(AppTexts.verifying);
    GeneralResponseModel? generalResponseModel = await authenticationRepository
        .loginWithEmailRepo(userModel.email!, userModel.password!);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
      Util.dismiss();
      Util.showToast(generalResponseModel?.status!.message! ??
          AppTexts.errorTryAGainLater);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///login with phone function
  ///
  Future<GeneralResponseModel?> loginWithPhone(UserModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.loginWithPhoneNumberRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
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
  Future<GeneralResponseModel?> signUpWithGoogle(UserModel userModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.signUpWithGoogleRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.showToast(generalResponseModel!.status!.message!);
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///login with google
  ///
  Future<GeneralResponseModel?> loginWithGoogle(UserModel userModel) async {
    GeneralResponseModel? generalResponseModel =
        await authenticationRepository.loginWithGoogleRepo(userModel);
    if (generalResponseModel?.status?.success == true) {
      Get.find<AuthenticationController>().resetUserLocalModel();
      Util.dismiss();
      Get.offAllNamed(routeDashboard);
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true)) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
      return generalResponseModel;
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }
}
