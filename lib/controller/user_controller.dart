import 'dart:developer';
import 'dart:io';
import 'package:select_elect/model/global/page.dart' as page;
import 'package:date_format/date_format.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/fcm_notifications.dart';
import 'package:select_elect/helpers/get_di.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/local_report_problem_model.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/repositories/user_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class UserController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
  late TabController timelineInfoTabController;
  ScrollController? scrollController = ScrollController();
  RxBool isSeeMoreAbout = false.obs;
  RxBool isProfileScroll = false.obs;
  RxBool isLogin = false.obs;
  RxBool isGuest = false.obs;
  RxString token = "".obs;
  File? profileImage;
  File? coverImage;
  RxBool isProfilePublic = true.obs;
  GlobalKey<FormState> userDetailsKey = GlobalKey();
  Rx<UserGlobal> userModel = UserGlobal().obs;
  TextEditingController dobController = TextEditingController();
  RxString currentAddress = "".obs;
  Position? currentPosition;

  ///User pages
  List<page.Page>? politicianList;
  List<page.Page>? partyList;
  List<page.Page>? organizationList;
  List<page.Page>? businessList;
  List<page.Page>? eventList;
  List<page.Page> allPagesList = [];

  ///report a problem
  Rx<LocalReportProblemModel> localReportProblem = LocalReportProblemModel().obs;
  GlobalKey<FormState> reportProblemKey = GlobalKey();

  // RxBool isFromProfileJobBoard = false.obs;

  ///local user model
  ///
  Rx<UserLocalModel> userLocalModel = UserLocalModel(gender: "Male").obs;

  @override
  Future<void> onInit() async {
    timelineInfoTabController = TabController(length: 4, vsync: this);
    await getCurrentPosition();
    Get.find<AppConfigController>().getCandidacyRelatedData();
    super.onInit();
    listenToUserProfileScrollingState();
    getUserAllPagesRequest();
  }

  updateIsGuest(bool value) {
    isGuest.value = value;
    update();
  }

  updateProfilePrivacy(bool value) {
    isProfilePublic.value = value;
    update();
  }

  ///function to add listener to listen the
  ///profile scrolling state
  listenToUserProfileScrollingState() {
    scrollController = ScrollController();
    scrollController!.addListener(() {
      if (scrollController!.position.userScrollDirection == ScrollDirection.forward) {
        isProfileScroll.value = false;
        update();
      }
      if (scrollController!.position.userScrollDirection == ScrollDirection.reverse) {
        isProfileScroll.value = true;
        update();
      }
    });
  }

  ///function to change the user about state
  ///expand to collapse or collapse to expand
  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }

  updateLocalValues(
    UserGlobal userModel,
    String tempToken,
  ) {
    token.value = tempToken;
    changeUserModel(userModel);
    update();
  }

  Future<void> loginAsUserLocally(
    UserGlobal userModel,
    String tempToken,
  ) async {
    if (kDebugMode) {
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

  Future<void> saveInfoInHive(UserGlobal userModel, {bool? isUpdate = false}) async {
    final userModelBox = Boxes.getUserModel();
    final isLoginBox = Boxes.getIsLogin();
    final isGuestBox = Boxes.getIsGuest();
    if (isUpdate!) {
      await userModelBox.clear();
      await userModelBox.put(AppTexts.hiveUserModel, userModel);
    } else {
      await userModelBox.put(AppTexts.hiveUserModel, userModel);
      await isLoginBox.put(AppTexts.hiveIsLogin, true);
      await isGuestBox.put(AppTexts.hiveIsGuest, false);
    }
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
    await Hive.deleteFromDisk();
    await hiveInIt();
    Util.dismiss();
    Get.offAllNamed(routeSplash);
    changeUserModel(UserGlobal());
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

  ///function to update timeline info selected tab index
  updateTimelineInfoTab(int index) {
    timelineInfoTabController.index = index;
    update();
  }

  DateTime selectedDate = DateTime.now();

  Future<void> openCalender(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime(DateTime.now().year - 18, DateTime.now().month, DateTime.now().day,
            DateTime.now().minute, DateTime.now().second, DateTime.now().millisecond),
        firstDate: DateTime(1930),
        lastDate: DateTime(DateTime.now().year - 18, DateTime.now().month, DateTime.now().day,
            DateTime.now().minute, DateTime.now().second, DateTime.now().millisecond),
        builder: (context, Widget? child) => Theme(
              data: calenderThemeData,
              child: child!,
            ));

    if (picked != null && picked != selectedDate) {
      String? formattedDate;
      selectedDate = picked;
      var parse = DateTime.parse(selectedDate.toString());

      formattedDate = formatDate(parse, [
        yyyy,
        '-',
        mm,
        '-',
        dd,
      ]);
      dobController.text = formattedDate;
      userLocalModel.value.dob = formattedDate;
      update();
    }
  }

  ///change cover picture on tap
  ///
  pickCoverPicture() {
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false).then((value) async {
        if (value != null) {
          coverImage = await Util().cropImage(value[0], true, false);
          if (coverImage != null && coverImage!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(null, coverImage);
          }

          // coverImage = File(value[0].path);
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false).then((value) async {
        if (value != null) {
          coverImage = await Util().cropImage(value[0], true, false);
          if (coverImage != null && coverImage!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(null, coverImage);
          }
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      removeProfileBannerImageRequest(0, 1);
    });
  }

  ///change profile picture on tap
  ///
  pickProfilePicture() {
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false).then((value) async {
        if (value != null) {
          profileImage = await Util().cropImage(value[0], false, true);
          if (profileImage != null && profileImage!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(profileImage, null);
          }
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false).then((value) async {
        if (value != null) {
          profileImage = await Util().cropImage(value[0], false, true);
          if (profileImage != null && profileImage!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(profileImage, null);
          }
          // profileImage = File(value[0].path);
          //
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      removeProfileBannerImageRequest(1, 0);
    });
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//-------------------------DATA ASSIGNMENTS TO UPDATE DETAILS-------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///function to assign data to update the user profile
  ///
  userProfileUpdateDataAssignment() {
    userLocalModel.value.firstName = userModel.value.firstName;
    userLocalModel.value.lastName = userModel.value.lastName;
    userLocalModel.value.userId = userModel.value.id;
    userLocalModel.value.address = userModel.value.address;
    userLocalModel.value.about = userModel.value.about;
    userLocalModel.value.gender = userModel.value.gender;
    userLocalModel.value.dob = userModel.value.dob;
    dobController.text = userModel.value.dob ?? "";
    userLocalModel.value.partyAffiliation = Get.find<AppConfigController>()
        .getAffiliationObjectFromId(userModel.value.partyAffiliationId!);
    update();
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//-------------------------------USER's REPO/API FUNCTIONS----------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///upload user profile, banner image or both
  ///
  Future<GeneralResponseModel?> uploadProfileAndBannerImagesRequest(
      File? profileImage, File? bannerImage) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().uploadProfileOrBannerImagesRepo(profileImage, bannerImage);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        addUpImagesToUserProfile(generalResponseModel.data['profile_image_full_url'],
            generalResponseModel.data['banner_image_full_url']);
        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///addUpProfileANDBannerImagesToProfile
  ///
  addUpImagesToUserProfile(String? profile, String? cover) {
    if (profileImage != null) {
      userModel.value.profileImage = profile;
      update();
      saveInfoInHive(userModel.value, isUpdate: true);
      Get.put(ProfileViewController());
      Get.find<ProfileViewController>().userProfileDetailsList.last.userGlobal?.profileImage =
          profile;
      Get.find<ProfileViewController>().update();
      userModel.value.profileImage = profile;
      update();
    }
    if (coverImage != null) {
      userModel.value.coverImage = cover;
      saveInfoInHive(userModel.value, isUpdate: true);
      Get.put(ProfileViewController());
      Get.find<ProfileViewController>().userProfileDetailsList.last.userGlobal?.coverImage = cover;
      Get.find<ProfileViewController>().update();
    }
    update();
  }

  ///removeProfileANDBannerImagesToProfile
  ///
  removeUserImagesFromUserObjects(int profile, int cover) async {
    if (profile == 1) {
      userModel.value.profileImage = null;
      await saveInfoInHive(userModel.value, isUpdate: true);
      if (Get.isRegistered<ProfileViewController>()) {
        ProfileViewController profileViewController = Get.find<ProfileViewController>();
        if (Get.find<ProfileViewController>().userProfileDetailsList.last.isPublicView == false) {
          Get.find<ProfileViewController>().userProfileDetailsList.last.userGlobal?.profileImage =
              null;
          profileViewController.update();
        }
      }
    }
    if (cover == 1) {
      userModel.value.coverImage = null;
      await saveInfoInHive(userModel.value, isUpdate: true);
      if (Get.isRegistered<ProfileViewController>()) {
        ProfileViewController profileViewController = Get.find<ProfileViewController>();
        if (Get.find<ProfileViewController>().userProfileDetailsList.last.isPublicView == false) {
          Get.find<ProfileViewController>().userProfileDetailsList.last.userGlobal?.coverImage =
              null;
          profileViewController.update();
        }
      }
    }
    update();
  }

  ///remove user's profile or banner image or both
  ///
  Future<GeneralResponseModel?> removeProfileBannerImageRequest(int profile, int banner) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().removeProfileOrBannerImagesRepo(profile, banner);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        removeUserImagesFromUserObjects(profile, banner);
        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///API function to get user/voter profile details
  ///
  Future<GeneralResponseModel?> getUserDetailsRequest(int id,
      {bool? isPrivate = false, bool? getUserTimeline = true}) async {
    try {
      GeneralResponseModel? generalResponseModel = await UserRepository().getProfileDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        // Util.showToast(generalResponseModel!.status!.message!);
        if (isPrivate!) {
          saveInfoInHive(UserGlobal.fromJson(generalResponseModel?.data), isUpdate: true);
        }
        Util.dismiss();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in get user profile details $e");
      Util.dismiss();
      return null;
    }
  }

  ///API function to update user/voter profile
  ///
  Future<GeneralResponseModel?> updateUserVoterProfile(UserLocalModel localModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().updateUserProfileRepo(localModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        saveInfoInHive(UserGlobal.fromJson(generalResponseModel.data), isUpdate: true);
        userModel.value = UserGlobal.fromJson(generalResponseModel.data);
        if (Get.isRegistered<ProfileViewController>() &&
            Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
          Get.find<ProfileViewController>().userProfileDetailsList.last.userGlobal =
              UserGlobal.fromJson(generalResponseModel.data);
          Get.find<ProfileViewController>().update();
        }
        Util.dismiss();
        update();
        Get.back();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in update user's profile $e");
      Util.dismiss();
      return null;
    }
  }

  ///API function to update user/voter profile
  ///
  Future<GeneralResponseModel?> addDeviceInfoRequest() async {
    AndroidDeviceInfo? androidDeviceInfo;
    IosDeviceInfo? iosDeviceInfo;
    String? fcmToken;
    if (Platform.isAndroid) {
      androidDeviceInfo = await getAndroidDeviceInfo();
    } else if (Platform.isIOS) {
      iosDeviceInfo = await getIOSDeviceInfo();
    }
    fcmToken = await FCMNotifications().getFCMDeviceToken();

    try {
      GeneralResponseModel? generalResponseModel = await UserRepository().addDeviceToUserList(
          androidDeviceInfo != null ? androidDeviceInfo.id : iosDeviceInfo!.name,
          fcmToken!,
          Platform.isAndroid ? "Android" : "IOS");
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        saveInfoInHive(UserGlobal.fromJson(generalResponseModel.data), isUpdate: true);
        userModel.value = UserGlobal.fromJson(generalResponseModel.data);
        Util.dismiss();
        update();
        Get.back();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in update user's profile $e");
      Util.dismiss();
      return null;
    }
  }

  ///API function to logout the user
  ///
  Future<GeneralResponseModel?> logoutFromServerRequest() async {
    AndroidDeviceInfo? androidDeviceInfo;
    IosDeviceInfo? iosDeviceInfo;
    if (Platform.isAndroid) {
      androidDeviceInfo = await getAndroidDeviceInfo();
    } else if (Platform.isIOS) {
      iosDeviceInfo = await getIOSDeviceInfo();
    }
    try {
      GeneralResponseModel? generalResponseModel = await UserRepository().logoutFromServerRepo(
          androidDeviceInfo != null ? androidDeviceInfo.id : iosDeviceInfo!.name);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast("Logged out successfully");
        Util.dismiss();
        update();
        await Get.find<UserController>().updateIsGuest(false);
        await Get.find<UserController>().logoutLocally();
        Get.offAllNamed(routeSplash);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in logout request $e");
      Util.dismiss();
      return null;
    }
  }

  ///Api Deactivate My Account
  Future<GeneralResponseModel?> deactivateMyAccountRequest() async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().deactivateAccountRepo(userModel.value.id!);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        await logoutFromServerRequest();

        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in update user's profile $e");
      Util.dismiss();
      return null;
    }
  }

  ///report a problem
  Future<GeneralResponseModel?> reportAppProblemRequest() async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await UserRepository().reportAppProblemRepo(localReportProblem.value);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);

      localReportProblem.value = LocalReportProblemModel();
      localReportProblem.value.problemMedia = null;
      update();
      Util.dismiss();
      Get.toNamed(routeReportAProblemSuccess);
      update();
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

  ///get user all pages
  Future<GeneralResponseModel?> getUserAllPagesRequest() async {
    partyList = [];
    politicianList = [];
    politicianList = [];
    eventList = [];
    businessList = [];
    update();
    GeneralResponseModel? generalResponseModel = await UserRepository().getUserPagesRepo();
    if (generalResponseModel?.status?.success == true) {
      if (generalResponseModel?.data['Political Party'] != null &&
          generalResponseModel?.data['Political Party'].isNotEmpty) {
        partyList = List<page.Page>.from(
                generalResponseModel?.data['Political Party'].map((e) => page.Page.fromJson(e)))
            .toList();
      }
      if (generalResponseModel?.data['Politician'] != null &&
          generalResponseModel?.data['Politician'].isNotEmpty) {
        politicianList = List<page.Page>.from(
            generalResponseModel?.data['Politician'].map((e) => page.Page.fromJson(e))).toList();
      }
      if (generalResponseModel?.data['Organization'] != null &&
          generalResponseModel?.data['Organization'].isNotEmpty) {
        organizationList = List<page.Page>.from(
            generalResponseModel?.data['Organization'].map((e) => page.Page.fromJson(e))).toList();
      }
      if (generalResponseModel?.data['Event'] != null &&
          generalResponseModel?.data['Event'].isNotEmpty) {
        eventList = List<page.Page>.from(
            generalResponseModel?.data['Event'].map((e) => page.Page.fromJson(e))).toList();
      }
      if (generalResponseModel?.data['Business'] != null &&
          generalResponseModel?.data['Business'].isNotEmpty) {
        businessList = List<page.Page>.from(
            generalResponseModel?.data['Business'].map((e) => page.Page.fromJson(e))).toList();
      }
      allPagesList = [];
      allPagesList.addAll(politicianList ?? []);
      allPagesList.addAll(partyList ?? []);
      allPagesList.addAll(organizationList ?? []);
      allPagesList.addAll(businessList ?? []);
      allPagesList.addAll(eventList ?? []);
      update();
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Util.showErrorSnackBar("Location services are disabled. Please enable the services");
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Util.showErrorSnackBar("Location permissions are denied");
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      Util.showErrorSnackBar(
          "Location permissions are permanently denied, we cannot request permissions.");
      return false;
    }
    return true;
  }

  Future<void> getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      currentPosition = position;
      update();
      _getAddressFromLatLng(position);
    }).catchError((e) {
      debugPrint(e.toString());
    });
  }

  Future<void> _getAddressFromLatLng(Position position) async {
    await placemarkFromCoordinates(currentPosition!.latitude, currentPosition!.longitude)
        .then((List<Placemark> placemarks) {
      Placemark place = placemarks[0];

      currentAddress.value =
          '${place.street}, ${place.subLocality}, ${place.subAdministrativeArea}, ${place.postalCode}';
      update();
    }).catchError((e) {
      debugPrint(e.toString());
    });
  }

  ///API function to logout the user
  ///
  Future<GeneralResponseModel?> blockUserPageRequest(int blockedId, int blockerId) async {
    Get.back();
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().blockRequest(blockedId, blockerId);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel?.status?.message ?? "");
        update();
        Get.back();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log("Exception in block request $e");
      Util.dismiss();
      return null;
    }
  }

//
// updateIsFromProfileJobBoard(bool value) {
//   isFromProfileJobBoard.value = value;
//   update();
// }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//-------------------------REPORT A PROBLEM API AND DATA ASSIGNMENT-------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/
  addUpReportProblemDataToLocalModel(dynamic value, ReportProblemEnum reportEnums) {
    switch (reportEnums) {
      case ReportProblemEnum.title:
        localReportProblem.value.title = value;
        update();
        break;
      case ReportProblemEnum.description:
        localReportProblem.value.description = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $reportEnums----->");
        }
    }
  }

  addedSelectedImagesToReportProblemModel(
    XFile file,
  ) {
    localReportProblem.value.problemMedia;
    localReportProblem.value.problemMedia = File(file.path);
    update();
  }
}
