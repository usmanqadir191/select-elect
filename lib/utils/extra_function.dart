import 'dart:developer';
import 'package:date_format/date_format.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/splash_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/states_models/volunteer_work_types.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/position_badges/elected.dart';
import 'package:select_elect/screens/components/position_badges/running.dart';
import 'package:select_elect/utils/util.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

String? emailValidator(String? value, String? validationError) {
  value = value.toString().trim();

  if (value == 'null' || value.isEmpty) {
    return validationError ?? AppTexts.emptyField;
  } else if (!value.contains("@") || !value.contains(".")) {
    return AppTexts.invalidEmail;
  } else if (value.contains(" ")) {
    return AppTexts.emailContainWhiteSpaces;
  }
  return null;
}

String? emailValidatorEmpty(String? value, String? validationError) {
  value = value.toString();
  if (value == "") {
  } else if (!value.contains("@") || !value.contains(".")) {
    return AppTexts.invalidEmail;
  } else if (value.contains(" ")) {
    return AppTexts.emailContainWhiteSpaces;
  }
  return null;
}

String? passwordValidator(String? value, String? validationError) {
  value = value.toString().trim();
  if (value == 'null' || value.isEmpty) {
    return validationError ?? AppTexts.emptyField;
  } else if (value.length < 8) {
    return AppTexts.passwordLength;
  }
  return null;
}

String? phoneValidator(String? value, String? validationError) {
  RegExp exp = RegExp(r"^\+(?:\d\s?){10,15}\d$");
  value = value.toString().trim();
  if (value == 'null' || value.isEmpty) {
    return validationError ?? AppTexts.emptyField;
  } else if (value.isNotEmpty) {
    if (exp.hasMatch(value)) {
      return null;
    } else {
      return AppTexts.invalidPhoneNumber;
    }
  } else {
    return "Phone is required";
  }
}

getUserCurrentAddress() async {
  List<Placemark> placemarks = await placemarkFromCoordinates(52.2165157, 6.9437819);
  return placemarks.first;
}

String? simpleValidator(String? value, String? validationMsg) {
  value = value.toString().trim();
  if (value == 'null' || value.isEmpty) {
    return validationMsg ?? AppTexts.emptyField;
  }
  return null;
}

///function to split full name
///into first and last name
dynamic splitFullNameToFirstAndLastName(String fullName, {bool? isSplitOnly = false}) {
  var names = fullName.split(" ");
  names.removeWhere((element) => element == "");
  if (names.length <= 2) {
    if (isSplitOnly!) {
      return names;
    } else {
      if (names.isEmpty) {
        return "";
      } else if (names.length == 1) {
        return getFirstLetterOfNames(names[0], "");
      } else if (names.length == 2) {
        return getFirstLetterOfNames(names[0], names[1]);
      }
    }
  } else if (names.length > 2) {
    List<String> listOfNames = [];
    listOfNames.add(names[0]);
    listOfNames.add(names.last);
    if (isSplitOnly!) {
      return listOfNames;
    } else {
      return getFirstLetterOfNames(listOfNames[0], listOfNames[1]);
    }
  }
  return null;
}

String? getFirstLetterOfNames(String firstName, String lastName) {
  String shortName = "";
  if (firstName.isNotEmpty) {
    shortName = firstName[0].toUpperCase();
  }
  if (lastName.isNotEmpty) {
    shortName = shortName + lastName[0].toUpperCase();
  }
  return shortName;
}

///function to add base url to image path
///
addBaseUrlToImagePath(String? imagePath) {
  if (imagePath?.isNotEmpty ?? false) {
    if ((imagePath?.contains("http://") ?? false) || (imagePath?.contains("https://") ?? false)) {
      return imagePath;
    } else {
      return "${ApiHelper().imagesBaseUrl}$imagePath";
    }
  } else {
    return "";
  }
}

///function to check is content is expired or not
///
isExpired(String? date, String? time) {
  List<String> yMD = [];
  List<String> hM = [];
  if (date != null) {
    yMD = date.split("-");
  }
  if (time != null) {
    hM = time.split(":");
  }

  DateTime? expirationDate = DateTime(
      int.parse(yMD.isNotEmpty ? yMD.first : DateTime.now().year.toString()),
      int.parse(yMD.length > 1 ? yMD[1] : DateTime.now().month.toString()),
      int.parse(yMD.length > 2 ? yMD.last : DateTime.now().day.toString()),
      int.parse(hM.isNotEmpty ? hM.first : DateTime.now().hour.toString()),
      int.parse(hM.length > 1 ? hM[1] : DateTime.now().minute.toString()));
  if (DateTime.now().toLocal().isBefore(expirationDate)) {
    return false;
  } else {
    return true;
  }
}

///format int counter to different units on the basis of value
///
formatTheCounter(int count) {}

///generate dynamic link for reset password
///
Future<Uri?> generateDynamicLink(String email) async {
  try {
    final dynamicLinkParams = DynamicLinkParameters(
      link: Uri.parse("https://selectnelect.page.link/resetPassword?email=$email"),
      uriPrefix: "https://selectnelect.page.link",
      androidParameters: const AndroidParameters(packageName: "com.app.selectnelect"),
      iosParameters: const IOSParameters(
          appStoreId: "6471562386",
          bundleId: "com.app.selectnelect",
          customScheme: "https://selectnelect.page.link/resetPassword",
          minimumVersion: "1"),
    );
    final dynamicLink = await FirebaseDynamicLinks.instance
        .buildShortLink(dynamicLinkParams, shortLinkType: ShortDynamicLinkType.unguessable);
    log("dynamicLink.path => ${dynamicLink.shortUrl.path}");
    log("preview.path => ${dynamicLink.previewLink?.path}");
    if (kDebugMode) {
      print(dynamicLink);
    }
    return dynamicLink.shortUrl;
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    return null;
  }
}

///generate dynamic link to share the comparison results
///
///generate dynamic link for reset password
///
Future<Uri?> generateDynamicLinkForComparisonResults(List<int> ids, PageTypeEnums pageType) async {
  try {
    final dynamicLinkParams = DynamicLinkParameters(
      link: Uri.parse(
          "https://selectnelect.page.link/shareProfile?firstId=${ids[0]}&secondId=${ids[1]}&pageType=$pageType"),
      uriPrefix: "https://selectnelect.page.link",
      androidParameters: const AndroidParameters(packageName: "com.app.selectnelect"),
      iosParameters: const IOSParameters(
          appStoreId: "6471562386",
          bundleId: "com.app.selectnelect",
          customScheme: "https://selectnelect.page.link/resetPassword",
          minimumVersion: "1"),
    );
    final dynamicLink = await FirebaseDynamicLinks.instance
        .buildShortLink(dynamicLinkParams, shortLinkType: ShortDynamicLinkType.unguessable);
    if (kDebugMode) {
      print(dynamicLink);
    }
    return dynamicLink.shortUrl;
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    return null;
  }
}

///function to format volunteer types into single string
///
String formatVolunteerTypesToSingleString(List<VolunteerWorkTypes> volunteerTypes) {
  String volunteerTypesString = '';
  if (volunteerTypes.length == 1) {
    volunteerTypesString = volunteerTypes[0].name ?? "";
  } else {
    for (int i = 0; i < volunteerTypes.length; i++) {
      if (i < volunteerTypes.length - 1) {
        volunteerTypesString = "$volunteerTypesString${volunteerTypes[i].name!}, ";
      } else {
        volunteerTypesString = "$volunteerTypesString & ${volunteerTypes[i].name}";
      }
    }
  }
  return volunteerTypesString;
}

///return name for post
///

String returnNameForPost(UserGlobal? user) {
  if (user != null) {
    if (user.page != null) {
      return user.page?.displayName ?? "";
    } else {
      return "${user.firstName ?? ""}${user.lastName != null && user.lastName!.isNotEmpty ? " ${user.lastName!}" : ""}";
    }
  } else {
    return "@user";
  }
}

///checkForTimelineImage
///
String? returnImageForTimelinePosts(
    GlobalTimelineModel timelinePost, TimelineTypeEnums timelineTypeEnum) {
  if (timelineTypeEnum == TimelineTypeEnums.IssueTimeline) {
    if (timelinePost.issueId == timelinePost.user?.id) {
      return timelinePost.user?.page?.profileImage;
    } else {
      List<GlobalIssueModel>? issues = Get.find<IssuesController>()
          .issuesListing
          ?.where((element) => element.page?.user?.id == timelinePost.issueId)
          .toList();
      if (issues?.isNotEmpty ?? false) {
        return issues?.first.page?.profileImage;
      } else {
        return null;
      }
    }
  } else {
    if (timelinePost.user?.page != null) {
      return timelinePost.user?.page?.profileImage;
    } else {
      return timelinePost.user?.profileImage;
    }
  }
}

///return image for post
///
String? returnImageForPost(UserGlobal? user, {bool? fromCreatedBy = false}) {
  if (user != null) {
    if (user.page != null) {
      if (fromCreatedBy!) {
        return user.profileImage;
      } else {
        return user.page?.profileImage;
      }
    } else {
      return user.profileImage;
    }
  } else {
    return null;
  }
}

///return image for post
///
bool isShowFollowOnTimeLine(GlobalTimelineModel timeline) {
  if (timeline.user != null && timeline.user?.id != Get.find<UserController>().userModel.value.id) {
    if (timeline.issueId == null &&
        timeline.user?.page?.createdBy != Get.find<UserController>().userModel.value.id) {
      return !(timeline.user!.isFollowed!);
    } else if (timeline.user?.page != null &&
        timeline.user?.page?.createdBy != Get.find<UserController>().userModel.value.id) {
      return !(timeline.createdBy!.isFollowed!);
    } else {
      return false;
    }
  } else {
    return false;
  }
}

///return image for post
///
bool isShowFollowOnTimeLineCopy(GlobalTimelineModel timeline) {
  if (timeline.user != null || timeline.user?.page != null) {
    if (timeline.user?.page != null) {
      if (timeline.issueId == timeline.user?.id) {
        return !(timeline.user!.isFollowed!);
      } else if (timeline.user?.page?.createdBy != Get.find<UserController>().userModel.value.id &&
          timeline.user?.page?.pageableType != PageTypeEnums.Event.name) {
        return !(timeline.user!.isFollowed!);
      } else {
        return false;
      }
    } else if (timeline.user != null &&
        timeline.user?.id != Get.find<UserController>().userModel.value.id) {
      return !(timeline.user!.isFollowed!);
    } else {
      return false;
    }
  } else if (timeline.user?.id != Get.find<UserController>().userModel.value.id) {
    return !(timeline.user!.isFollowed!);
  } else {
    return false;
  }
}

///return image for post
///
bool isShowFollowOnListing(UserGlobal user) {
  if (user.page != null) {
    if (user.page?.createdBy != Get.find<UserController>().userModel.value.id &&
        user.page?.pageableType != PageTypeEnums.Event.name) {
      return true;
    } else {
      return false;
    }
  } else if (user.id != Get.find<UserController>().userModel.value.id) {
    return true;
  } else {
    return false;
  }
}

///generate dynamic link for reset password
///
Future<Uri?> generateDynamicLinkForPageProfile(int id, PageTypeEnums pageType, bool isPrivateView,
    {int? pageId}) async {
  try {
    final dynamicLinkParams = DynamicLinkParameters(
      link: Uri.parse(
          "https://selectnelect.page.link/shareProfile?id=$id&pageType=${pageType.name.replaceAll("_", " ")}&isPrivateView=$isPrivateView&pageId=$pageId"),
      uriPrefix: "https://selectnelect.page.link",
      androidParameters: const AndroidParameters(packageName: "com.app.selectnelect"),
      iosParameters: const IOSParameters(
          appStoreId: "6471562386",
          bundleId: "com.app.selectnelect",
          customScheme: "https://selectnelect.page.link/shareProfile",
          minimumVersion: "1"),
    );
    final dynamicLink = await FirebaseDynamicLinks.instance
        .buildShortLink(dynamicLinkParams, shortLinkType: ShortDynamicLinkType.unguessable);
    log("dynamicLink.path => ${dynamicLink.shortUrl.path}");
    log("preview.path => ${dynamicLink.previewLink?.path}");
    if (kDebugMode) {
      print(dynamicLink);
    }
    return dynamicLink.shortUrl;
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    return null;
  }
}

///generate dynamic link for product
///
Future<Uri?> generateDynamicLinkForProduct(int id, bool isPrivateView) async {
  try {
    final dynamicLinkParams = DynamicLinkParameters(
      link: Uri.parse(
          "https://selectnelect.page.link/shareProfile?id=$id&pageType=Product&isPrivateView=$isPrivateView"),
      uriPrefix: "https://selectnelect.page.link",
      androidParameters: const AndroidParameters(packageName: "com.app.selectnelect"),
      iosParameters: const IOSParameters(
          appStoreId: "6471562386",
          bundleId: "com.app.selectnelect",
          customScheme: "https://selectnelect.page.link/shareProfile",
          minimumVersion: "1"),
    );
    final dynamicLink = await FirebaseDynamicLinks.instance
        .buildShortLink(dynamicLinkParams, shortLinkType: ShortDynamicLinkType.unguessable);
    return dynamicLink.shortUrl;
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    return null;
  }
}

///comparison results routing of compare results
///
comparisonProfileRoutingFromDynamicLink(Map queryParams) async {
  try {
    Get.find<HomeController>().compareTwoCandidates(
        [int.parse(queryParams["firstId"]), int.parse(queryParams["secondId"])]);
  } catch (e) {
    log("Exception in compare routing =? ${e.toString()}");
  }
}

///function to decide is to show loading on gettingMoreData
///
showLoadingOnGettingMoreData(bool updatePage) {
  if (updatePage) {
    return true;
  } else {
    return false;
  }
}

///politician's profile routing from dynamic link
///
politicianProfileRoutingFromDynamicLink(Map queryParams) async {
  try {
    Get.put(PoliticianController(isPrivateView: bool.parse(queryParams['isPrivateView']!).obs));
    await Get.find<PoliticianController>().goToMyPoliticianDetailScreen(
        !bool.parse(queryParams['isPrivateView']!), int.parse(queryParams['id']!));
  } catch (e) {
    log("Exception in profile routing =? ${e.toString()}");
  }
}

///political party profile routing from dynamic links
///
partyProfileRoutingFromDynamicLinks(Map queryParams) {
  try {
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.goToPartyOrOrganizationDetailsScreen(
        int.parse(queryParams['id']!), int.parse(queryParams['pageId']!),
        isPublicView: !bool.parse(queryParams['isPrivateView']!), isParty: true);
  } catch (e) {
    log("Exception in profile routing => ${e.toString()}");
  }
}

///business profile routing from dynamic links
///
businessProfileRoutingFromDynamicLinks(Map queryParams) {
  try {
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.addListenerToSuggestedVendorsScrollController();
    discoverSearchController.goToVendorDetailsScreen(
        int.parse(queryParams['id']!), int.parse(queryParams['id']!),
        isPrivate: bool.parse(queryParams['isPrivateView']!));
  } catch (e) {
    log("Exception in profile routing");
  }
}

///organization profile details routing from dynamic links
///
organizationProfileRoutingFromDynamicLinks(Map queryParams) {
  try {
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.goToPartyOrOrganizationDetailsScreen(
        int.parse(queryParams['id']!), int.parse(queryParams['id']!),
        isPublicView: !bool.parse(queryParams['isPrivateView']!), isParty: false);
  } catch (e) {
    log("Exception in profile routing");
  }
}

///event details routing from dynamic links
///
eventRoutingFromDynamicLinks(Map queryParams) {
  try {
    Get.put(EventController());
    EventController eventController = Get.find<EventController>();
    eventController.goToEventDetail(int.parse(queryParams['pageId']), int.parse(queryParams['id']),
        isPublic: queryParams["isPrivateView"] == "True" ? 0 : 1);
  } catch (e) {
    log("Exception in profile routing => ${e.toString()}");
  }
}

///issue details routing from dynamic links
///
issueRoutingFromDynamicLinks(Map queryParams) {
  try {
    Get.put(IssuesController());
    IssuesController issueController = Get.find<IssuesController>();
    issueController.goToIssueDetailScreen(int.parse(queryParams['id']));
  } catch (e) {
    log("Exception in profile routing => ${e.toString()}");
  }
}

///product details routing from dynamic links
///
productRoutingFromDynamicLinks(Map queryParams) {
  try {
    Get.put(VendorController());
    VendorController businessController = Get.find<VendorController>();
    Get.toNamed(routeProductDetail, arguments: bool.parse(queryParams['isPrivateView']));
    businessController.getProductDetailRequest(int.parse(queryParams['id']));
  } catch (e) {
    log("Exception in product routing => ${e.toString()}");
  }
}

///user profile routing from dynamic links
///
userProfileRoutingFromDynamicLinks(Map queryParams) async {
  try {
    Get.put(ProfileViewController());
    await Get.find<ProfileViewController>().goToUserDetailsScreen(int.parse(queryParams['id']!),
        isPublicView: !bool.parse(queryParams['isPrivateView']!));
  } catch (e) {
    log("Exception in profile routing");
  }
}

///handle link data
///
handleDynamicLinksViaListener() async {
  try {
    await FirebaseDynamicLinks.instance.onLink.forEach((element) async {
      PendingDynamicLinkData? data = element;
      final queryParams = data.link.queryParameters;
      if (queryParams.isNotEmpty) {
        handleLinkData(queryParams);
      }
    });
  } catch (e) {
    log("exception in dynamic link data => ${e.toString()}");
  }
}

handleLinkData(Map queryParams) async {
  if (queryParams['email'] != null) {
    Get.offAllNamed(routeChangePassword, arguments: queryParams['email']);
  } else if (queryParams['id'] != null && queryParams['pageType'] != null) {
    switch (queryParams['pageType']) {
      case "Politician":
        {
          politicianProfileRoutingFromDynamicLink(queryParams);
          break;
        }
      case "Political Party":
        {
          partyProfileRoutingFromDynamicLinks(queryParams);
          break;
        }
      case "Business":
        {
          businessProfileRoutingFromDynamicLinks(queryParams);
          break;
        }

      case "User":
        {
          userProfileRoutingFromDynamicLinks(queryParams);
          break;
        }

      case "Organization":
        {
          organizationProfileRoutingFromDynamicLinks(queryParams);
          break;
        }
      case "Issue":
        {
          issueRoutingFromDynamicLinks(queryParams);
          break;
        }
      case "Event":
        {
          eventRoutingFromDynamicLinks(queryParams);
          break;
        }
      case "Product":
        {
          productRoutingFromDynamicLinks(queryParams);
          break;
        }
    }
  } else if (queryParams['firstId'] != null &&
      queryParams['secondId'] != null &&
      queryParams['pageType'] != null) {
    comparisonProfileRoutingFromDynamicLink(queryParams);
  }
}

///check for dynamic link
///
///
///
functionToCheckDynamicState(PendingDynamicLinkData? data) {
  Future.delayed(const Duration(milliseconds: 700), () {
    if (data != null) {
      handleLinkData(data.link.queryParameters);
    }
  });
}

///check for user initial routing
///
checkForUserLoginRouting() {
  Future.delayed(const Duration(milliseconds: 1000), () async {
    final box = Boxes.getIsLogin();
    bool? isLogin = box.get(AppTexts.hiveIsLogin);
    PendingDynamicLinkData? link = await FirebaseDynamicLinks.instance.getInitialLink();
    if (isLogin != null && isLogin == true) {
      bool navCheck = await Get.find<SplashController>().userIsLogin();
      if (navCheck) {
        Get.find<AppConfigController>().getCandidacyRelatedData();
        Get.offAllNamed(routeDashboard);
        functionToCheckDynamicState(link);
      }
    } else {
      final guestBox = Boxes.getIsGuest();
      bool? isGuest = guestBox.get(AppTexts.hiveIsGuest);
      if (isGuest != null && isGuest == true) {
        bool navCheck = await Get.find<SplashController>().guestIsLogin();
        if (navCheck) {
          Get.find<AppConfigController>().getCandidacyRelatedData();
          Get.offAllNamed(routeDashboard);
          functionToCheckDynamicState(link);
        }
      } else {
        Get.offAllNamed(routeOnBoarding);
        functionToCheckDynamicState(link);
      }
    }
  });
}

///phone input formatters
///
List<TextInputFormatter> phoneInputFormatters() {
  return [
    LengthLimitingTextInputFormatter(10),
    FilteringTextInputFormatter.allow(
      RegExp("[0-9]"),
    ),
  ];
}

///handle permissions for user current location
///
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

///get current user position
///
Future<String?>? getCurrentPosition() async {
  final hasPermission = await _handleLocationPermission();

  if (!hasPermission) return null;
  return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
      .then((Position position) async {
    String? address = await _getAddressFromLatLng(position);
    return address;
  }).catchError((e) {
    debugPrint(e.toString());
    return null;
  });
}

Future<String?>? _getAddressFromLatLng(Position position) async {
  return await placemarkFromCoordinates(position.latitude, position.longitude)
      .then((List<Placemark> placemarks) {
    Placemark place = placemarks[0];
    return '${place.street}, ${place.subLocality}, ${place.subAdministrativeArea}, ${place.postalCode}';
  }).catchError((e) {
    debugPrint(e.toString());
    return e.toString();
  });
}

///check for is continue or completed
///
checkForIsContinue(String year) {
  if (int.parse(year) >= DateTime.now().year) {
    return "Present";
  } else {
    return year;
  }
}

///check for correct badge according to the
///elected and end year of term
///
Widget? getBadge(String year, bool wasElected) {
  if (wasElected && checkForIsContinue(year) == "Present") {
    return const PositionRunningBadge();
  } else if (wasElected) {
    return const PositionElectedBadge();
  } else {
    return null;
  }
}

Future shareIndent(String? subject, String text) async {
  await Share.share(text, subject: subject);
}

///function to get Android device info
Future<AndroidDeviceInfo>? getAndroidDeviceInfo() async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
  if (kDebugMode) {
    print('Running on ${androidInfo.model}');
  }
  return androidInfo;
}

///function to get IOS device info
Future<IosDeviceInfo>? getIOSDeviceInfo() async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  IosDeviceInfo iosDeviceInfo = await deviceInfo.iosInfo;
  if (kDebugMode) {
    print('Running on ${iosDeviceInfo.model}');
  }
  return iosDeviceInfo;
}

String formatTheDuration(Duration duration) {
  final hh = (duration.inHours).toString().padLeft(2, '0');
  final mm = (duration.inMinutes % 60).toString().padLeft(2, '0');
  final ss = (duration.inSeconds % 60).toString().padLeft(2, '0');
  if (hh == "00") {
    return '$mm:$ss';
  } else {
    return '$hh:$mm:$ss';
  }
}

///format the date
///
formatTheDateTime(String date) {
  String formatsDate = "";
  var parse = DateTime.parse(date);
  log(parse.toString());
  formatsDate = formatDate(parse, [
    yyyy,
    '-',
    mm,
    '-',
    dd,
  ]);
  return formatsDate;
}

formatTheDateTimeForEndorsement(String date) {
  String formatsDate = "";
  var parse = DateTime.parse(date);
  formatsDate = formatDate(parse.toLocal(), [dd, ' ', M, ' at ', hh, ':', nn, ' ', "am"]);
  return formatsDate;
}

///format the date
///
formatTheDateTimeForPostIfDifferenceIsMoreThanTowDays(String date) {
  String formatsDate = "";
  var parse = DateTime.parse(date);
  formatsDate = formatDate(parse, [
    MM,
    " ",
    dd,
    ", ",
    yyyy,
  ]);
  return formatsDate;
}

///format the post time
///
String postTimeFormat(String date) {
  DateTime dateTime = DateTime.parse(date);
  DateTime currentDate = DateTime.now().toUtc();
  if (currentDate.difference(dateTime).inMinutes < 1) {
    return TimeDifferenceEnums.now.name;
  } else if (currentDate.difference(dateTime).inDays < 1) {
    if (currentDate.difference(dateTime).inMinutes < 60) {
      if (currentDate.difference(dateTime).inMinutes <= 1) {
        return "${currentDate.difference(dateTime).inMinutes} ${TimeDifferenceEnums.min.name}";
      } else {
        return "${currentDate.difference(dateTime).inMinutes} ${TimeDifferenceEnums.mins.name}";
      }
    } else if (currentDate.difference(dateTime).inHours < 24) {
      if (currentDate.difference(dateTime).inHours <= 1) {
        return "${currentDate.difference(dateTime).inHours} ${TimeDifferenceEnums.hr.name}";
      } else {
        return "${currentDate.difference(dateTime).inHours} ${TimeDifferenceEnums.hrs.name}";
      }
    }
  } else if (currentDate.difference(dateTime).inDays == 1) {
    return TimeDifferenceEnums.yesterday.name;
  } else {
    return formatTheDateTimeForPostIfDifferenceIsMoreThanTowDays(date);
  }
  return "";
}

formatMeetingTime(String time) {
  DateTime currentDate = DateTime.now();

  //first split & convert in Int
  List<String> timeComponents = time.split(":");
  int hours = int.parse(timeComponents[0]);
  int minutes = int.parse(timeComponents[1]);
  int seconds = int.parse(timeComponents[2]);
  //DateTime Conversion
  DateTime dateTimeObject =
      DateTime(currentDate.year, currentDate.month, currentDate.day, hours, minutes, seconds);
  // Format
  String formattedTime = formatDate(dateTimeObject, ['hh', ':', 'nn', ' ', 'am']);

  return formattedTime;
}

///open time calender to select time
///
Future<DateTime?> openCalenderToSelectDate(BuildContext context, DateTime? initialDate) async {
  return await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: initialDate ?? DateTime.now(),
      lastDate: DateTime(2300),
      builder: (context, Widget? child) => Theme(
            data: calenderThemeData,
            child: child!,
          ));
}

///time picker to pick the time
///
///Open TimePicker
Future<TimeOfDay?> openTimePicker(
    BuildContext context, bool isStart, TimeOfDay? initialTime) async {
  return await showTimePicker(
    context: context,
    initialTime: initialTime ?? TimeOfDay.now(),
    initialEntryMode: TimePickerEntryMode.dial,
    orientation: Orientation.portrait,
    builder: (BuildContext context, Widget? child) {
      return Theme(
        data: Theme.of(context).copyWith(
            materialTapTargetSize: MaterialTapTargetSize.padded,
            unselectedWidgetColor: AppColors.white,
            colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                surface: AppColors.white,
                onSurface: AppColors.generalPrimary,
                onPrimary: AppColors.white,
                secondary: AppColors.generalPrimary,
                onSecondary: AppColors.generalPrimary,
                background: AppColors.background,
                onBackground: AppColors.white)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(
              alwaysUse24HourFormat: false,
            ),
            child: child!,
          ),
        ),
      );
    },
  );
}

///launch url
///
functionToLaunchURL(String url) async {
  String validUrl = url;
  if (url.contains("http") || url.contains("https")) {
  } else {
    validUrl = "https://$validUrl";
  }
  final uri = Uri.parse(validUrl); //Twitter's URL
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Could not launch $validUrl';
  }
}

///open map
void openMap(String address) async {
  String query = Uri.encodeComponent(address);
  String googleUrl = "google.navigation:q=$query";
  Uri googleUri = Uri.parse(googleUrl);

  if (await canLaunchUrl(googleUri)) {
    await launchUrl(googleUri);
  }
}

launchMapIOS(BuildContext context, {String? address}) async {
  var url = '';
  var urlAppleMaps = '';

  String query = Uri.encodeComponent(address!);

  urlAppleMaps = 'https://maps.apple.com/?q=$query';

  if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
    await launchUrl(Uri.parse(urlAppleMaps));
  } else {
    throw 'Could not launch $url';
  }
}

///function to get title for issue post
///
String? getTitleOfPoster(GlobalTimelineModel timelineModel, TimelineTypeEnums timelineTypeEnums) {
  if (timelineTypeEnums == TimelineTypeEnums.IssueTimeline) {
    if (timelineModel.issueId == timelineModel.user?.id) {
      return "${timelineModel.createdBy!.firstName!} ${timelineModel.createdBy!.lastName!}";
    } else if (timelineModel.issueId != null) {
      if (timelineModel.user?.page != null) {
        return timelineModel.user?.firstName;
      } else {
        return "${timelineModel.user!.firstName!} ${timelineModel.user?.lastName ?? ""}";
      }
    } else {
      return "";
    }
  } else {
    return "${timelineModel.createdBy!.firstName!} ${timelineModel.createdBy?.lastName ?? ""}";
  }
}

///function to get
///
String? getImageForPoster(GlobalTimelineModel timelineModel, TimelineTypeEnums timelineTypeEnums) {
  if (timelineTypeEnums == TimelineTypeEnums.IssueTimeline) {
    if (timelineModel.issueId == timelineModel.user?.id) {
      return timelineModel.createdBy?.profileImage;
    } else {
      if (timelineModel.issueId != null) {
        if (timelineModel.user?.page != null) {
          return timelineModel.user?.page?.profileImage;
        } else {
          return timelineModel.user?.profileImage;
        }
      } else {
        return "";
      }
    }
  } else {
    return timelineModel.createdBy?.profileImage;
  }
}

///function to format the date
///
functionToFormatTheDate(String date, List<String> formats) {
  var parse = DateTime.parse(date);
  return formatDate(parse.toLocal(), formats);
}

///function to format the time
///
functionToFormatTheTime(TimeOfDay time, context, bool? is24h) {
  final MaterialLocalizations localizations = MaterialLocalizations.of(context);
  return localizations.formatTimeOfDay(
    time,
    alwaysUse24HourFormat: is24h ?? true,
  );
}

launchCaller(String phoneNumber) async {
  Uri url = Uri(scheme: "tel", path: phoneNumber);
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}

Future sendEmail(String fromEmail, String subject, String body) async {
  Uri emailUri = Uri.parse("mailto:$fromEmail");
  emailUri = Uri.parse("mailto:$fromEmail?subject=$subject&body=$body");
  if (await launchUrl(emailUri)) {
    //app opened
  } else {
    //app is not opened
  }
}

void pickFile() async {
  final result = await FilePicker.platform.pickFiles(allowMultiple: false);

  // if no file is picked
  if (result == null) return;
}

///global function to download media from post
///

downloadMediaToDevice(List<dynamic> media) async {
  for (int i = 0; i < media.length; i++) {
    Get.find<CommonApiController>().receivedMedia = 0;
    Get.find<CommonApiController>().totalMedia = 0;
    try {
      var response = await Dio().get(media[i], options: Options(responseType: ResponseType.bytes),
          onReceiveProgress: (int received, int? total) {
        if (total != null && total > 0) {
          int percentage = ((received / total) * 100).floor();
          updateNotification(percentage, i == media.length - 1);
        }
      });
      final result = await ImageGallerySaver.saveImage(Uint8List.fromList(response.data),
          quality: 100, name: media[i].toString().split("/").last);
      print(result);
    } catch (e) {
      print('Error: $e');
    }
    // Get.back();
  }
}

///update media downloading progress notification
///
Future<void> updateNotification(int progress, bool playSound) async {
  var androidPlatformChannelSpecifics = AndroidNotificationDetails(
    'download_progress',
    'Download Progress',
    channelDescription: 'Shows download progress',
    icon: "app_icon",
    importance: Importance.high,
    priority: Priority.high,
    showProgress: true,
    maxProgress: 100,
    enableVibration: progress == 100 && playSound ? true : false,
    playSound: progress == 100 && playSound ? true : false,
    onlyAlertOnce: true,
    progress: progress,
  );

  var iOSPlatformChannelSpecifics = const DarwinNotificationDetails(
    badgeNumber: 0,
    presentSound: true,
  );

  var platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
    iOS: iOSPlatformChannelSpecifics,
  );
  if (progress < 100) {
    await FlutterLocalNotificationsPlugin().show(
      0,
      'Downloading Image',
      'Download progress: $progress%',
      platformChannelSpecifics,
      payload: 'item x',
    );
  } else {
    // Display notification for completed download
    await FlutterLocalNotificationsPlugin().show(
      0,
      'Image Downloaded',
      'Image has been successfully downloaded.',
      platformChannelSpecifics,
      payload: 'item x',
    );
    await FlutterLocalNotificationsPlugin().cancel(0);
  }
}

///function to return title for downloading media
///
titleForDownloadingMedia(int index) {
  if (index == 0) {
    return "1st media";
  } else if (index == 1) {
    return "2nd Media";
  } else if (index == 2) {
    return "3rd Media";
  } else if (index == 3) {
    return "4rth media";
  }
}

final calenderThemeData = ThemeData().copyWith(
    unselectedWidgetColor: AppColors.white,
    colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        onSurface: AppColors.generalPrimary,
        background: AppColors.white,
//correct
        onBackground: AppColors.white));

///function to close keyboard when button is tapped
///
closeKeyBoard(BuildContext context) {
  FocusScope.of(context).unfocus();
}

const List<Tab> tabs = [
  Tab(
    child: Text(AppTexts.findYourBallot),
  ),
  Tab(
    child: Text(AppTexts.newsfeed),
  ),
];
const List<Tab> positionIssues = [
  Tab(
    child: Text(AppTexts.general),
  ),
  Tab(
    child: Text(AppTexts.custom),
  ),
];
const List<Tab> homePoliticianProfile = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.timeline),
  ),
];

const List<Tab> businessProfileTab = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.timeline),
  ),
  Tab(
    child: Text(AppTexts.products),
  ),
];

const List<Tab> userProfileTabs = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.timeline),
  ),
  Tab(
    child: Text(AppTexts.media),
  ),
];

List<Tab> homePoliticianStatsTab = [
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.follower),
  ),
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.endorsements),
  ),
// const Tab(
//   iconMargin: EdgeInsets.zero,
//   child: Text(AppTexts.endorsed),
// ),
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.likes),
  ),
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.volunteers),
  ),
];

List<Tab> organizationTab = [
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.follower),
  ),
// const Tab(
//   iconMargin: EdgeInsets.zero,
//   child: Text(AppTexts.endorsed),
// ),
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.likes),
  ),
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.volunteers),
  ),
];
List<Tab> vendorTab = [
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.follower),
  ),
  const Tab(
    iconMargin: EdgeInsets.zero,
    child: Text(AppTexts.likes),
  ),
];
const List<Tab> postInfoTabs = [
  Tab(
    child: Text(AppTexts.likes),
  ),
  Tab(
    child: Text(AppTexts.shares),
  )
];

const List<Tab> politiciansTab = [
  Tab(
    child: Text(AppTexts.following),
  ),
  Tab(
    child: Text(AppTexts.manage),
  ),
];

const List<Tab> myInfoTabs = [
  Tab(
    child: Text(AppTexts.followers),
  ),
  Tab(
    child: Text(AppTexts.following),
  ),
  Tab(
    child: Text(AppTexts.endorsed),
  ),
  Tab(
    child: Text(AppTexts.volunteered),
  )
];

const List<Tab> searchTabs = [
  Tab(
    child: Text(AppTexts.posts),
  ),
  Tab(
    child: Text(AppTexts.politicians),
  ),
  Tab(
    child: Text(AppTexts.people),
  ),
  Tab(
    child: Text(AppTexts.organizations),
  ),
  Tab(
    child: Text(AppTexts.parties),
  ),
  Tab(
    child: Text(AppTexts.vendors),
  ),
  Tab(
    child: Text(AppTexts.issues),
  ),

  ///Commenting the job search for time being
// Tab(
//   child: Text(AppTexts.jobs),
// ),
  Tab(
    child: Text(AppTexts.event),
  ),
];

const List<Tab> discoverTabs = [
  Tab(
    child: Text(AppTexts.politicians),
  ),
  Tab(
    child: Text(AppTexts.people),
  ),
  Tab(
    child: Text(AppTexts.parties),
  ),
  Tab(
    child: Text(AppTexts.organizations),
  ),
  Tab(
    child: Text(AppTexts.vendors),
  ),
  Tab(
    child: Text(AppTexts.issues),
  )
];

const List<Tab> compareTAbs = [
  Tab(
    child: Text(AppTexts.generalElection),
  ),
  Tab(
    child: Text(AppTexts.primaryElection),
  ),
  Tab(
    child: Text(AppTexts.presidentialElection),
  ),
];

final List<String> stats = [
  'Arizona',
  'California',
  'Colorado',
  'Florida',
  'Georgia',
  'Idaho',
];
final List<String> positions = [
  'President',
  'Vice President',
  'Governor of a state',
  'Chief Justice',
  'Speaker',
];
final List<String> years = [
  '2024',
  '2020',
  '2016',
  '2012',
  '2008',
];
final List<String> party = [
  'Democratic Party',
  'Republican Party',
  'The Green Party',
  'Peace and Freedom Party',
];
final List<String> accordionHeading = [
  'Economy',
  'Education',
  'Healthcare',
  'Immigration',
  "Criminal Justice",
  "Energy and environmental issues",
  "Foreign policy",
  "Family Values",
  "Faith & Religious Freedom",
];

final List<String> accordionHeading1 = [
  'Economy',
  'Education',
  'Healthcare',
  'Immigration',
  "Criminal Justice",
  "Energy and environmental issues",
  "Foreign policy",
  "Family Values",
  "Faith & Religious Freedom",
];

// 'Professional Experience',
// 'Political Experience',
// 'Volunteer Work',
final List<String> resultImage = [
  AppAssets.candidate,
  AppAssets.candidate1,
  AppAssets.candidate,
  AppAssets.candidate,
  AppAssets.candidate,
  AppAssets.candidate,
  AppAssets.candidate,
];

final List<String> heading = [
  "President of the United States",
  "Vice President of the United States",
  "U.S. Senator",
  "U.S. Senator"
];
final List<String> volunteerTypeList = [
  "Formal",
  "Governance",
  "Non-Formal",
  "Social Action",
  "Project",
  "Other",
];
final List<String> whoIsEndorsing = [
  "Me",
// "My Page",
// "My Parties",
// "My Organizations",
];
final List<String> adminRoles = [
  "Editor",
  "View Only",
// "My Page",
// "My Parties",
// "My Organizations",
];
final List<String> partisanship = [
  "Partisan",
  "Non-Partisan",
];
final List<String> whoIsEndorsingGroups = [
  "Mike Campaign",
  "Stacy Campaign",
  "Kevin Campaign",
];

final List<String> adminName = [
  "Cory Skinner (You)",
  "Emma Watson",
  "Lara Croft",
];
final List<String> adminPosition = [
  "Owner",
  "Admin",
  "Admin",
];

final List<String> partyDetailList = [
  AppTexts.about,
  AppTexts.partyPosition,
  AppTexts.ideology,
  AppTexts.spectrum,
  AppTexts.missionStatement,
];

final List<String> organizationList = [
  AppTexts.about,
  AppTexts.missionStatement,
];
final List<String> filters = [
  AppTexts.all,
  AppTexts.people,
  AppTexts.politicians,
  AppTexts.parties,
  AppTexts.organizations,
];
final List<String> filterIssues = [
  AppTexts.all,
  "Federal",
  "State",
  "County",
  "City",
  "Judicial",
  "School Board",
];

final List<String> notificationFilter = [
  AppTexts.unReadAll,
];

final List<String> notificationPageFilter = [
  "Joseph R. Biden",
  "Donald Trump",
  "Politician Name",
];

final List<String> natureOfIssue = ["Issue 1", "Issue 2", "Issue 3", "Issue 4", "Other"];

final List<Map<String, dynamic>> adsData = [
  {
    "type": "image",
    "data": "assets/images/ad1.png",
  },
  {
    "type": "image",
    "data": "assets/images/ad2.png",
  },
  {
    "type": "video",
    "data": "assets/images/ad3.mp4",
  },
];

const List<Tab> userJobBoardTabs = [
  Tab(
    child: Text(AppTexts.explore),
  ),
  Tab(
    child: Text(AppTexts.applied),
  ),
  Tab(
    child: Text(AppTexts.myCv),
  )
];

const List<Tab> userMeetingsTabs = [
  Tab(
    child: Text(AppTexts.upcoming),
  ),
  Tab(
    child: Text(AppTexts.past),
  ),
];
const List<Tab> manageJobDetailTabs = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.applicant),
  ),
];
const List<Tab> meetingTabs = [
  Tab(
    child: Text(AppTexts.manage),
  ),
  Tab(
    child: Text(AppTexts.upcoming),
  ),
  Tab(
    child: Text(AppTexts.past),
  ),
];
const List<Tab> publicExploreEvent = [
  Tab(
    child: Text(AppTexts.explore),
  ),
  Tab(
    child: Text(AppTexts.manageEvent),
  ),
];
const List<Tab> meetingDetailTab = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.invitees),
  ),
];
const List<Tab> meetingInviteesTabs = [
  Tab(
    child: Text(AppTexts.persons),
  ),
  Tab(
    child: Text(AppTexts.invitees),
  ),
];
const List<Tab> exploreEventDetail = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.timeline),
  ),
];
final List<String> jobFilter = [AppTexts.active, AppTexts.expired];
final List<String> applicantsFilter = [
  AppTexts.all,
  AppTexts.pending,
  AppTexts.approved,
  AppTexts.declined
];
final List<String> sortPostBy = [
  AppTexts.recent,
  AppTexts.mostLike,
  AppTexts.mostComment,
];

final List<String> posterType = [
  AppTexts.organization,
  AppTexts.party,
];

final List<String> pollOption = [
  AppTexts.option1,
  AppTexts.option2,
];

Map<dynamic, dynamic> pollData = {
  'id': 1,
  'question': 'Is Flutter the best framework for building cross-platform applications?',
  'end_date': DateTime(2023, 11, 21),
  'options': [
    {
      'id': 1,
      'title': 'Absolutely',
      'votes': 40,
    },
    {
      'id': 2,
      'title': 'Maybe',
      'votes': 20,
    },
    {
      'id': 3,
      'title': 'Meh!',
      'votes': 10,
    },
  ],
};

final List<String> issueDummy = [
  "Federal",
  "State",
  "County",
  "City",
  "Judicial",
  "School Board",
];
