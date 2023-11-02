import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_party_detail_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/page.dart' as page;
import 'package:select_elect/model/global/states_models/following.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';
import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_party/party_detail_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/repositories/organization_repository.dart';
import 'package:select_elect/repositories/party_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PartyController extends GetxController
    with GetSingleTickerProviderStateMixin {
  PartyController({
    required this.isParty,
  });

  ///locale objects and variables listing => we are using local things to handle user inputs and interactions with the system
  TabController? tabController;
  RxInt currentStep = 1.obs;
  RxBool isProfileScroll = false.obs;
  Rx<AddPartyModel> localAddParty = AddPartyModel(
          partyDetails: PartyDetailModel(),
          partyContactInfo: PartyContactInfoModel())
      .obs;
  Rx<VerificationModel> localVerificationModel = VerificationModel(
          documentType: VerificationDocumentsEnums.passport_id.name)
      .obs;
  List<TextEditingController> emailLists = [];
  List<TextEditingController> phoneList = [];
  RxBool partyISPublic = true.obs;
  RxBool isPublic = true.obs;
  ScrollController? partyProfileScrollController = ScrollController();
  ScrollController? timelineScrollController = ScrollController();
  ScrollController followingPartiesScrollController = ScrollController();
  ScrollController? partyListingScrollController = ScrollController();
  ScrollController? associatedPoliticiansScrollController = ScrollController();
  ScrollController? organizationsListingScrollController = ScrollController();
  ScrollController followingOrgScrollController = ScrollController();
  RxnInt selectIndex = RxnInt();
  RxnInt partyEndorsementIndex = RxnInt();
  RxBool isParty = true.obs;
  RxInt selectedPartyId = 0.obs;
  RxInt currentPageId = 0.obs;
  Rx<int> currentStateId = 0.obs;

  ///form keys
  ///
  GlobalKey<FormState> partyDetailsFormKey = GlobalKey();
  GlobalKey<FormState> partyContactInfoFormKey = GlobalKey();

  ///global models to hold data that we are getting from APIs
  ///
  List<GlobalVendorModel>? myOrganizations;
  List<GlobalVendorModel>? myParties;
  List<page.Page>? associatedPoliticians;
  List<Following>? followingParties;
  List<Following>? followingOrganizations;
  GlobalPartyDetailModel? partyDetail;
  GlobalPartyDetailModel? myPartyDetails;
  List<List<String>> detailList = [];
  Following? lastUnfollowedObject;

  GlobalPaginationModel timelinePagination = GlobalPaginationModel();
  GlobalPaginationModel myTimelinePagination = GlobalPaginationModel();
  GlobalPaginationModel associatedPoliticiansPag = GlobalPaginationModel();
  List<GlobalTimelineModel>? myTimelineListing;
  List<GlobalTimelineModel>? timelineListing;

  ///my parties and organizations pagination objects
  GlobalPaginationModel myOrganizationPaginationModel = GlobalPaginationModel();
  GlobalPaginationModel myPartiesPaginationModel = GlobalPaginationModel();
  GlobalPaginationModel followingPartiesPagination = GlobalPaginationModel();
  GlobalPaginationModel followingOrganizationsPagination =
      GlobalPaginationModel();

  @override
  void onInit() {
    // tabController = TabController(length: 3, vsync: this);
    tabController = isParty.isTrue
        ? TabController(length: 5, vsync: this)
        : TabController(length: 4, vsync: this);
    addListenerToPartyProfileScrolling();
    addListenerToPartiesScrolling();
    addListenerToFollowingPartiesScrolling();
    addListenerToOrganizationsScrolling();
    addListenerToAssociatedPoliticiansScrolling();
    addListenerToTimelineScrolling();
    log(isParty.value.toString());
    if (isParty.isTrue) {
      getMyPartiesListingRequest();
      getFollowingPartiesListing(
          Get.find<UserController>().userModel.value.id!);
    } else {
      getMyOrganizationsListingRequest();
      getFollowingOrganizationsListing(
          Get.find<UserController>().userModel.value.id!);
    }
    addNewEmailField();
    addNewPhoneField();
    super.onInit();
  }

  ///add listener to profile scrolling controller
  ///
  addListenerToPartyProfileScrolling() {
    partyProfileScrollController!.addListener(() {
      if (partyProfileScrollController!.position.userScrollDirection ==
          ScrollDirection.forward) {
        isProfileScroll.value = false;
        update();
      }
      if (partyProfileScrollController!.position.userScrollDirection ==
          ScrollDirection.reverse) {
        isProfileScroll.value = true;
        update();
      }
    });
  }

  ///function to update selected state
  ///
  updateStateId(int stateId) {
    currentStateId.value = stateId;
    update();
  }

  String? checkForAddPoliticianButtonState() {
    if (isParty.isTrue) {
      if (currentStep.value == 1 || currentStep.value == 2) {
        return AppTexts.next;
      } else if (currentStep.value == 3) {
        if (localAddParty.value.manifesto == null) {
          return AppTexts.skip;
        } else {
          return AppTexts.next;
        }
      } else if (currentStep.value == 4) {
        if (localAddParty.value.coverPhoto == null &&
            localAddParty.value.profilePhoto == null) {
          return AppTexts.skip;
        } else {
          return AppTexts.next;
        }
      } else if (currentStep.value == 5) {
        return AppTexts.submit;
      }
    } else {
      if (currentStep.value == 1 || currentStep.value == 2) {
        return AppTexts.next;
      } else if (currentStep.value == 3) {
        if (localAddParty.value.coverPhoto == null &&
            localAddParty.value.profilePhoto == null) {
          return AppTexts.skip;
        } else {
          return AppTexts.next;
        }
      } else if (currentStep.value == 4) {
        return AppTexts.submit;
      }
    }

    return null;
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  void removeEmail(index) {
    emailLists.removeAt(index);
    update();
  }

  void addNewEmailField({String? initialText}) {
    emailLists.add(TextEditingController(
        text: (initialText != [] && (initialText?.isNotEmpty ?? false))
            ? initialText
            : ""));
    log(emailLists.length.toString());
    update();
  }

  void removePhone(index) {
    phoneList.removeAt(index);
    update();
  }

  void addNewPhoneField({String? initialText}) {
    phoneList.add(TextEditingController(text: initialText));
    update();
  }

  updatePartyIsPublic(bool val) {
    partyISPublic.value = val;
    update();
  }

  updateSelectedIndexOnPartyView(int? val) {
    selectIndex.value = val;
    update();
  }

  updateSelectedIndexOnEndorse(int? val) {
    partyEndorsementIndex.value = val;
    update();
  }

  updateStatInfoTab(int index) {
    tabController!.index = index;
    update();
  }

  updateIsParty(bool value) {
    isParty.value = value;
    update();
  }

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].currentVisibleMedia = page + 1;
    }
    update();
  }

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].isExpanded = true;
    }
    update();
  }

  ///check for contact info heading visibility
  ///
  contactInfoHeadingVisibility(GlobalPartyDetailModel? details) {
    if (((details!.page?.email?.isNotEmpty ?? false) &&
            details.page!.email![0].isNotEmpty) ||
        ((details.page?.phoneNumber?.isNotEmpty ?? false) &&
            details.page!.phoneNumber![0].isNotEmpty) ||
        (details.page?.websiteLink != null) ||
        (details.page?.facebookLink != null) ||
        (details.page?.linkedInLink != null) ||
        (details.page?.twitterLink != null) ||
        (details.page?.youtubeLink != null)) {
      return true;
    } else {
      return false;
    }
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].isExpanded = false;
    }
    update();
  }

  ///add listener to parties
  ///scrolling controller
  ///
  addListenerToPartiesScrolling() {
    partyListingScrollController!.addListener(() {
      if (partyListingScrollController!.position.maxScrollExtent ==
          partyListingScrollController!.position.pixels) {
        if (myPartiesPaginationModel.currentPage! <
            myPartiesPaginationModel.lastPage!) {
          getMyPartiesListingRequest(updatePage: true);
        }
      }
    });
  }

  ///add listener to associated politicians
  ///scrolling controller
  ///
  addListenerToAssociatedPoliticiansScrolling() {
    associatedPoliticiansScrollController!.addListener(() {
      if (associatedPoliticiansScrollController!.position.maxScrollExtent ==
          associatedPoliticiansScrollController!.position.pixels) {
        if (associatedPoliticiansPag.currentPage! <
            associatedPoliticiansPag.lastPage!) {
          getAssociatedPoliticiansListingRequest(partyDetail?.id ?? 0,
              updatePage: true);
        }
      }
    });
  }

  ///adding scrolling listener to following parties scroll controller
  ///listing scroll controller
  ///
  addListenerToFollowingPartiesScrolling() {
    followingPartiesScrollController.addListener(() {
      if (followingPartiesScrollController.position.maxScrollExtent ==
          followingPartiesScrollController.position.pixels) {
        if (followingPartiesPagination.currentPage! <
            followingPartiesPagination.lastPage!) {
          getFollowingPartiesListing(
              Get.find<UserController>().userModel.value.id!,
              updatePage: true);
        }
      }
    });
  }

  ///adding scrolling listener to following organizations scroll controller
  ///listing scroll controller
  ///
  addListenerToFollowingOrganizationsScrolling() {
    followingOrgScrollController.addListener(() {
      if (followingOrgScrollController.position.maxScrollExtent ==
          followingOrgScrollController.position.pixels) {
        if (followingOrganizationsPagination.currentPage! <
            followingOrganizationsPagination.lastPage!) {
          getFollowingOrganizationsListing(
              Get.find<UserController>().userModel.value.id!,
              updatePage: true);
        }
      }
    });
  }

  ///add listener to parties
  ///scrolling controller
  ///
  addListenerToOrganizationsScrolling() {
    organizationsListingScrollController!.addListener(() {
      if (organizationsListingScrollController!.hasClients &&
          organizationsListingScrollController!.position.maxScrollExtent ==
              organizationsListingScrollController!.position.pixels) {
        if (myOrganizationPaginationModel.currentPage! <
            myOrganizationPaginationModel.lastPage!) {
          getMyOrganizationsListingRequest(updatePage: true);
        }
      }
    });
  }

  ///add listener to timeline scroll controller
  ///scrolling controller
  ///
  addListenerToTimelineScrolling() {
    timelineScrollController!.addListener(() {
      if (timelineScrollController!.position.maxScrollExtent ==
          timelineScrollController!.position.pixels) {
        if (timelinePagination.currentPage! < timelinePagination.lastPage!) {
          getPartyOrgTimelineListing(partyDetail?.id ?? 0,
              updatePage: true, isPrivate: !isPublic.value);
        }
      }
    });
  }

  ///save party details to locale model
  ///
  addUpPartyDetailsToLocal(dynamic value, PartyDetailEnums partyDetailEnum) {
    log("value => $value");
    log("enum => $partyDetailEnum");
    switch (partyDetailEnum) {
      case PartyDetailEnums.name:
        localAddParty.value.partyDetails.partyName = value;
        update();
        break;
      case PartyDetailEnums.partyLevel:
        localAddParty.value.partyDetails.partyLevel = value;
        update();
        break;
      case PartyDetailEnums.affiliation:
        localAddParty.value.partyDetails.affiliation = value;
        update();
        break;
      case PartyDetailEnums.stateName:
        localAddParty.value.partyDetails.county = null;
        localAddParty.value.partyDetails.state = value;
        update();
        break;
      case PartyDetailEnums.county:
        localAddParty.value.partyDetails.county = value;
        update();
        break;
      case PartyDetailEnums.about:
        localAddParty.value.partyDetails.about = value;
        update();
        break;
      case PartyDetailEnums.partyPosition:
        localAddParty.value.partyDetails.partyPosition = value;
        update();
        break;
      case PartyDetailEnums.ideology:
        localAddParty.value.partyDetails.ideology = value;
        update();
        break;
      case PartyDetailEnums.spectrum:
        localAddParty.value.partyDetails.spectrum = value;
        update();
        break;
      case PartyDetailEnums.missionStatement:
        localAddParty.value.partyDetails.missionStatement = value;
        update();
        break;
      case PartyDetailEnums.geographicalLevel:
        localAddParty.value.partyDetails.partyLevel = value;
        update();
        break;
      case PartyDetailEnums.partisanship:
        localAddParty.value.partyDetails.partisanship = value;
        update();
        break;
      case PartyDetailEnums.partyAffiliation:
        localAddParty.value.partyDetails.partyAffiliation = value;
        log("party affiliation: ${value.toJson()}");
        log("party affiliation id: ${localAddParty.value.partyDetails.partyAffiliation?.id}");
        update();
        break;
      case PartyDetailEnums.organizationIdeology:
        localAddParty.value.partyDetails.organizationIdeology = value;
        update();
        break;
      case PartyDetailEnums.typeOfOrganization:
        localAddParty.value.partyDetails.organizationType = value;
        update();
        break;
      case PartyDetailEnums.address:
        localAddParty.value.partyDetails.address = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $partyDetailEnum----->");
        }
    }
  }

  ///save party contact info to locale model
  ///
  addUpPartyContactInfoToLocal(
      dynamic value, PartyContactInfoEnums partyContactInfoEnum) {
    log("value => $value");
    log("enum => $partyContactInfoEnum");
    switch (partyContactInfoEnum) {
      case PartyContactInfoEnums.officialWebsite:
        localAddParty.value.partyContactInfo?.officialWebsite = value;
        update();
        break;
      case PartyContactInfoEnums.facebookLink:
        localAddParty.value.partyContactInfo?.fbLink = value;
        update();
        break;
      case PartyContactInfoEnums.twitterLink:
        localAddParty.value.partyContactInfo?.twitterLink = value;
        update();
        break;
      case PartyContactInfoEnums.linkedInLink:
        localAddParty.value.partyContactInfo?.linkedinLink = value;
        update();
        break;
      case PartyContactInfoEnums.youtubeLink:
        localAddParty.value.partyContactInfo?.ytLink = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $partyContactInfoEnum----->");
        }
    }
  }

  ///validate party details form
  ///
  bool validatePartyDetailsForm() {
    if (partyDetailsFormKey.currentState!.validate()) {
      partyDetailsFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  ///validate party contact form
  ///
  bool validatePartyContactInfoForm() {
    if (partyContactInfoFormKey.currentState!.validate()) {
      partyContactInfoFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  ///prefill dropdown fields to avoid selection
  ///if user don't want to change for organization details
  ///
  prefillOrganizationDetailFromDropdownFields() {
    localAddParty.value.partyDetails.partyAffiliation =
        Get.find<AppConfigController>().partyAffiliations.first;
    localAddParty.value.partyDetails.partyLevel =
        Get.find<AppConfigController>().levels.first;
    localAddParty.value.partyDetails.organizationIdeology =
        Get.find<AppConfigController>().organizationIdeology.first;
    localAddParty.value.partyDetails.organizationType =
        Get.find<AppConfigController>().organizationTypes.first;
  }

  ///prefill dropdown fields to avoid selection
  ///if user don't want to change for party details
  ///
  prefillPartyDetailFormDropdownFields() {
    localAddParty.value.partyDetails.partyLevel =
        Get.find<AppConfigController>().levels.first;
    localAddParty.value.partyDetails.partyAffiliation =
        Get.find<AppConfigController>().partyAffiliations.first;
    localAddParty.value.partyDetails.organizationIdeology =
        Get.find<AppConfigController>().organizationIdeology.first;
    localAddParty.value.partyDetails.state =
        Get.find<AppConfigController>().states.first;
    localAddParty.value.partyDetails.county =
        localAddParty.value.partyDetails.state?.stateCounties?.first;
  }

  ///change cover picture on tap
  ///
  pickCoverPicture(String type) {
    localAddParty.value = AddPartyModel(partyDetails: PartyDetailModel());
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false)
          .then(
        (value) async {
          if (value != null) {
            localAddParty.value.coverPhoto =
                await Util().cropImage(value[0], true, false);
            localAddParty.value.currentPartyId = selectedPartyId.value;
            if (localAddParty.value.coverPhoto != null &&
                localAddParty.value.coverPhoto!.path.isNotEmpty) {
              uploadProfileAndBannerImagesRequest(localAddParty.value,
                  fromProfile: true, type: type);
            }

            // localAddParty.value.coverPhoto = File(value[0].path);

            // uploadProfileAndBannerImagesRequest(localAddParty.value,
            //     fromProfile: true, type: type);
          }
          Get.back();
        },
      );
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localAddParty.value.coverPhoto =
              await Util().cropImage(value[0], true, false);
          localAddParty.value.currentPartyId = selectedPartyId.value;
          if (localAddParty.value.coverPhoto != null &&
              localAddParty.value.coverPhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localAddParty.value,
                fromProfile: true, type: type);
          }

          //
          // uploadProfileAndBannerImagesRequest(localAddParty.value,
          //     fromProfile: true, type: type);
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          selectedPartyId.value,
          0,
          1,
          type.contains("Party")
              ? PageTypeEnums.Political_Party
              : PageTypeEnums.Organization);
    });
  }

  ///function to route the user to endorsement screen
  ///with necessary data
  goToEndorsementRoute(PageTypeEnums pageTypeEnums) {
    Get.put(StatesController());
    Get.find<StatesController>().localEndorsementSetter(
        partyDetail!.page!.id!,
        partyDetail?.page?.partyAffiliationId != null &&
                partyDetail?.page?.partyAffiliationId != 0
            ? Get.find<AppConfigController>()
                .getPartyNameFromId(partyDetail?.page?.partyAffiliationId)
            : "",
        partyDetail!.page!.displayName!,
        partyDetail!.page!.profileImage ?? "",
        null,
        pageTypeEnums: pageTypeEnums);
    Get.put(PoliticianController(isPrivateView: false.obs));
    Get.toNamed(routeEndorse)
        ?.then((value) => Get.delete<PoliticianController>());
  }

  ///function to route the user to become a volunteer screen
  ///with necessary data
  goToVolunteerRoute(PageTypeEnums pageTypeEnums) {
    Get.put(StatesController());
    Get.find<StatesController>().localVolunteerSetter(
        partyDetail!.id!,
        partyDetail!.page!.id!,
        partyDetail?.page?.partyAffiliationId != null &&
                partyDetail?.page?.partyAffiliationId != 0
            ? Get.find<AppConfigController>()
                .getPartyNameFromId(partyDetail?.page?.partyAffiliationId)
            : "",
        partyDetail!.page!.displayName!,
        partyDetail!.page!.profileImage ?? "",
        null,
        partyDetail?.page?.volunteerModel,
        isUpdate: partyDetail?.page?.volunteerModel != null ? true : false,
        pageTypeEnums: pageTypeEnums);
    Get.toNamed(routeBecomeVolunteer)
        ?.then((value) => Get.delete<PoliticianController>());
  }

  ///change profile picture on tap
  ///
  pickProfilePicture(String type) {
    localAddParty.value = AddPartyModel(partyDetails: PartyDetailModel());
    Util.editProfilePicture(AppTexts.editProfilePicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localAddParty.value.profilePhoto =
              await Util().cropImage(value[0], false, true);
          localAddParty.value.currentPartyId = selectedPartyId.value;
          if (localAddParty.value.profilePhoto != null &&
              localAddParty.value.profilePhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localAddParty.value,
                fromProfile: true, type: type);
          }

          // localAddParty.value.profilePhoto = File(value[0].path);
          // localAddParty.value.currentPartyId = selectedPartyId.value;
          // uploadProfileAndBannerImagesRequest(localAddParty.value,
          //     fromProfile: true, type: type);
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false)
          .then((value) async {
        if (value != null) {
          localAddParty.value.profilePhoto =
              await Util().cropImage(value[0], false, true);
          localAddParty.value.currentPartyId = selectedPartyId.value;
          if (localAddParty.value.profilePhoto != null &&
              localAddParty.value.profilePhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localAddParty.value,
                fromProfile: true, type: type);
          }

          // localAddParty.value.profilePhoto = File(value[0].path);
          // localAddParty.value.currentPartyId = selectedPartyId.value;
          //
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          selectedPartyId.value,
          1,
          0,
          type.contains("Party")
              ? PageTypeEnums.Political_Party
              : PageTypeEnums.Organization);
    });
  }

  ///update profile image of a party
  ///
  addUpProfileImage(int userId, String profileImageUrl) {
    try {
      int? index = myParties?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalVendorModel? partyModel = myParties![index];
        partyModel.page ??= page.Page();
        partyModel.page?.profileImage = profileImageUrl;
        myParties?.removeAt(index);
        myParties?.insert(index, partyModel);
      }
    } catch (e) {
      log("exception in add up profile image for party");
    }
    update();
  }

  ///update profile image of a party
  ///
  removeProfileImage(int userId) {
    try {
      int? index = myParties?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalVendorModel? partyModel = myParties![index];
        partyModel.page ??= page.Page();
        partyModel.page?.profileImage = null;
        myParties?.removeAt(index);
        myParties?.insert(index, partyModel);
      }
    } catch (e) {
      log("exception in remove profile image for party");
    }
    update();
  }

  ///update banner image of a party
  ///
  addUpBannerImage(int userId, String bannerImageUrl) {
    try {
      int? index = myParties?.indexWhere((element) => element.id == userId);

      if (index != null) {
        GlobalVendorModel? partyModel = myParties![index];
        partyModel.page ??= page.Page();
        partyModel.page?.bannerImage = bannerImageUrl;
        myParties?.removeAt(index);
        myParties?.insert(index, partyModel);
      }
    } catch (e) {
      log("exception in add up banner image for party");
    }
    update();
  }

  ///remove banner image of a party
  ///
  removeBannerImage(int userId) {
    try {
      int? index = myParties?.indexWhere((element) => element.id == userId);

      if (index != null) {
        GlobalVendorModel? partyModel = myParties![index];
        partyModel.page ??= page.Page();
        partyModel.page?.bannerImage = null;
        myParties?.removeAt(index);
        myParties?.insert(index, partyModel);
      }
    } catch (e) {
      log("exception in remove banner image for party");
    }
    update();
  }

  ///update profile image of a organization
  ///
  addUpProfileImageOrganization(int userId, String profileImageUrl) {
    try {
      int? index =
          myOrganizations?.indexWhere((element) => element.id == userId);

      if (index != null) {
        GlobalVendorModel? organization = myOrganizations![index];
        organization.page ??= page.Page();
        organization.page?.profileImage = profileImageUrl;
        myOrganizations?.removeAt(index);
        myOrganizations?.insert(index, organization);
      }
    } catch (e) {
      log("exception in add up profile image for organization");
    }

    update();
  }

  ///remove profile image of a organization
  ///
  removeProfileImageOrganization(int userId) {
    try {
      int? index =
          myOrganizations?.indexWhere((element) => element.id == userId);

      if (index != null) {
        GlobalVendorModel? organization = myOrganizations![index];
        organization.page ??= page.Page();
        organization.page?.profileImage = null;
        myOrganizations?.removeAt(index);
        myOrganizations?.insert(index, organization);
      }
    } catch (e) {
      log("exception in remove profile image for organization");
    }

    update();
  }

  ///update banner image of a organization
  ///
  addUpBannerImageOrganization(int userId, String bannerImageUrl) {
    try {
      int? index =
          myOrganizations?.indexWhere((element) => element.id == userId);

      if (index != null) {
        GlobalVendorModel? organization = myOrganizations![index];
        organization.page ??= page.Page();
        organization.page?.bannerImage = bannerImageUrl;
        myOrganizations?.removeAt(index);
        myOrganizations?.insert(index, organization);
      }
    } catch (e) {
      log("exception in add up banner image for organization");
    }
    update();
  }

  ///remove banner image of a organization
  ///
  removeBannerImageOrganization(int userId) {
    try {
      int? index =
          myOrganizations?.indexWhere((element) => element.id == userId);

      if (index != null) {
        GlobalVendorModel? organization = myOrganizations![index];
        organization.page ??= page.Page();
        organization.page?.bannerImage = null;
        myOrganizations?.removeAt(index);
        myOrganizations?.insert(index, organization);
      }
    } catch (e) {
      log("exception in remove banner image for organization");
    }
    update();
  }

  ///add up profile or banner images for party or organization
  ///
  addUpProfileOrBannerImagesForPartyOrOrganization(
      GeneralResponseModel generalResponseModel,
      String type,
      bool fromProfile) {
    try {
      if (generalResponseModel.data['profile_image_full_url']
              ?.toString()
              .isNotEmpty ??
          false) {
        if (fromProfile) {
          partyDetail?.page?.profileImage =
              generalResponseModel.data['profile_image_full_url'];
        }
        if (type == "Political Party") {
          addUpProfileImage(generalResponseModel.data['user_id'],
              generalResponseModel.data['profile_image_full_url']);
        } else {
          addUpProfileImageOrganization(generalResponseModel.data['user_id'],
              generalResponseModel.data['profile_image_full_url']);
        }
      }
      if (generalResponseModel.data['banner_image_full_url']
              ?.toString()
              .isNotEmpty ??
          false) {
        if (fromProfile) {
          partyDetail?.page?.bannerImage =
              generalResponseModel.data['banner_image_full_url'];
        }
        if (type == "Political Party") {
          addUpBannerImage(generalResponseModel.data['user_id'],
              generalResponseModel.data['banner_image_full_url']);
        } else {
          addUpBannerImageOrganization(generalResponseModel.data['user_id'],
              generalResponseModel.data['banner_image_full_url']);
        }
      }
    } catch (e) {
      log("exception in adding up images => ${e.toString()}");
    }
  }

  ///remove profile or banner images for party or organization
  ///
  removeProfileOrBannerImagesForPartyOrOrganization(
      int userId, int profile, int banner, String type) {
    try {
      if (partyDetail != null) {
        if (profile == 1) {
          partyDetail?.page?.profileImage = null;
        }
        if (banner == 1) {
          partyDetail?.page?.bannerImage = null;
        }
      }
      if (profile == 1) {
        if (type == "Party") {
          removeProfileImage(userId);
        } else {
          removeProfileImageOrganization(userId);
        }
      }
      if (banner == 1) {
        if (type == "Party") {
          removeBannerImage(userId);
        } else {
          removeBannerImageOrganization(userId);
        }
      }
    } catch (e) {
      log("exception in removing images => ${e.toString()}");
    }
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------PARTY/ORGANIZATION STATES ON TAPS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///follow button On tap
  ///
  followButtonOnTap() async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().followRequest(
            PageTypeEnums.Page.name,
            partyDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      partyDetail?.page?.isFollowed = true;
      partyDetail?.page?.followersCount = partyDetail?.page?.followersCount + 1;
      try {
        if (lastUnfollowedObject?.followableId == partyDetail?.page?.id) {
          if (isParty.isTrue) {
            followingParties?.insert(0, lastUnfollowedObject!);
            if (Get.isRegistered<StatesController>()) {
              Get.find<StatesController>().followings ??= [];
              Get.find<StatesController>()
                  .followings
                  ?.add(lastUnfollowedObject!);
            }
            lastUnfollowedObject = null;
          } else {
            followingOrganizations?.insert(0, lastUnfollowedObject!);
            if (Get.isRegistered<StatesController>()) {
              Get.find<StatesController>().followings ??= [];
              Get.find<StatesController>()
                  .followings
                  ?.add(lastUnfollowedObject!);
            }
            lastUnfollowedObject = null;
          }
          Get.find<StatesController>().update();
        }
      } catch (e) {
        log("Exception: ${e.toString()}");
      }
      if (Get.isRegistered<DiscoverSearchController>()) {
        DiscoverSearchController discoverSearchController =
            Get.find<DiscoverSearchController>();
        if (isParty.isTrue) {
          discoverSearchController.followUnFollowEffectForPoliticalParty(
              partyDetail!.page!.id!,
              isGeneralSearch: discoverSearchController.isGeneralSearch.value);
        } else {
          discoverSearchController.followUnFollowEffectForOrganization(
              partyDetail!.page!.id!,
              isGeneralSearch: discoverSearchController.isGeneralSearch.value);
        }
      }
      update();
    }
  }

  ///unfollow button On tap
  ///
  unfollowButtonOnTap({isOrganization = false, int? id}) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().unfollowRequest(
            PageTypeEnums.Page.name,
            id ?? partyDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      if (id != null) {
        if (isParty.isTrue) {
          int? index = followingParties
              ?.indexWhere((element) => element.followableId == id);
          if (index != null && index != -1) {
            lastUnfollowedObject = followingParties?[index];
          }
          followingParties
              ?.removeWhere((element) => element.followableId == id);
        } else {
          int? index = followingOrganizations
              ?.indexWhere((element) => element.followableId == id);
          if (index != null && index != -1) {
            lastUnfollowedObject = followingOrganizations?[index];
          }
          followingOrganizations
              ?.removeWhere((element) => element.followableId == id);
        }
      } else {
        partyDetail?.page?.isFollowed = false;
        partyDetail?.page?.followersCount =
            partyDetail?.page?.followersCount - 1;
        if (isParty.isTrue) {
          int? index = followingParties?.indexWhere(
              (element) => element.followableId == partyDetail?.page?.id);
          if (index != null && index != -1) {
            lastUnfollowedObject = followingParties?[index];
          }
          followingParties?.removeWhere(
              (element) => element.followableId == partyDetail!.page!.id!);
        } else {
          int? index = followingOrganizations?.indexWhere(
              (element) => element.followableId == partyDetail!.page!.id!);
          if (index != null && index != -1) {
            lastUnfollowedObject = followingOrganizations?[index];
          }
          followingOrganizations?.removeWhere(
              (element) => element.followableId == partyDetail!.page!.id!);
        }
      }

      if (Get.isRegistered<DiscoverSearchController>()) {
        DiscoverSearchController discoverSearchController =
            Get.find<DiscoverSearchController>();
        addBackToDiscoverOnUnFollow();
        if (isParty.isTrue) {
          discoverSearchController.followUnFollowEffectForPoliticalParty(
              id ?? partyDetail!.page!.id!,
              isGeneralSearch: discoverSearchController.isGeneralSearch.value,
              isUnfollow: true);
        } else {
          discoverSearchController.followUnFollowEffectForOrganization(
              id ?? partyDetail!.page!.id!,
              isGeneralSearch: discoverSearchController.isGeneralSearch.value,
              isUnfollow: true);
        }
      }
      if (Get.isRegistered<StatesController>()) {
        StatesController statesController = Get.find<StatesController>();
        statesController.followUnFollowEffectForFollowings(
            id ?? partyDetail!.page!.id!,
            isFollow: false);
      }
      update();
    }
  }

  ///add profile back to discover on unfollow
  ///
  addBackToDiscoverOnUnFollow() {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    log("in add back model");
    try {
      if (partyDetail != null) {
        log("in discover main model");
        DiscoverPartyModel? discoverModel = DiscoverPartyModel(
            details: GlobalVendorModel(
              id: partyDetail!.id,
              name: partyDetail!.name,
              ideology: partyDetail?.ideologyId,
              partisanship: partyDetail?.partisanship,
              manifesto: partyDetail?.manifesto,
              missionStatement: partyDetail?.missionStatement,
              partyAffiliationId: partyDetail!.partyAffiliationId,
              createdBy: partyDetail!.page?.createdBy,
              updatedBy: partyDetail!.page?.updatedBy,
              page: partyDetail!.page,
            ),
            page: partyDetail!.page!);
        log("politician: ${discoverModel.details?.toJson()}");
        log("in discover main model");
        if (isParty.isTrue) {
          discoverSearchController.discoverMainModel?.suggestedParties
              ?.add(discoverModel);
        } else {
          discoverSearchController.discoverMainModel?.suggestedOrganizations
              ?.add(discoverModel);
        }
        if (discoverSearchController.searchController.text.isNotEmpty) {
          log("in discover search model");
          log(discoverSearchController.searchController.text);
          if (partyDetail?.page?.displayName?.toLowerCase().contains(
                  discoverSearchController.searchController.text
                      .toLowerCase()) ??
              false) {
            log("in discover search model");
            discoverSearchController.discoverSearchModel?.suggestedParties ??=
                [];
            discoverSearchController
                .discoverSearchModel?.suggestedOrganizations ??= [];
            if (isParty.isTrue) {
              discoverSearchController.discoverSearchModel?.suggestedParties
                  ?.add(discoverModel);
            } else {
              discoverSearchController
                  .discoverSearchModel?.suggestedOrganizations
                  ?.add(discoverModel);
            }
          }
        }
        if (isParty.isTrue) {
          if ((discoverSearchController.suggestedPartiesListing?.length ?? 0) <
              (discoverSearchController
                      .suggestedPartiesPagination.currentPage! *
                  10)) {
            discoverSearchController.suggestedPartiesListing
                ?.add(discoverModel);
          }
        } else {
          if ((discoverSearchController.suggestedOrganizationsListing?.length ??
                  0) <
              (discoverSearchController
                      .suggestedOrganizationsPagination.currentPage! *
                  10)) {
            discoverSearchController.suggestedOrganizationsListing
                ?.add(discoverModel);
          }
        }
      }
    } catch (e) {
      log("exception in adding back to discover: ${e.toString()}");
    }
    discoverSearchController.update();
  }

  ///like button On tap
  ///
  likeButtonOnTap() async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().likeRequest(
            PageTypeEnums.Page.name,
            partyDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      partyDetail?.page?.isLiked = true;
      partyDetail?.page?.likesCount = partyDetail?.page?.likesCount + 1;
      update();
      update();
    }
  }

  ///like button On tap
  ///
  unlikeButtonOnTap() async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().unlikeRequest(
            PageTypeEnums.Page.name,
            partyDetail!.page!.id!,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      partyDetail?.page?.isLiked = false;
      partyDetail?.page?.likesCount = partyDetail?.page?.likesCount - 1;
      update();
    }
  }

  ///likes listing on tap
  ///
  likesOnTap() {
    isParty.isTrue ? tabController?.animateTo(3) : tabController?.animateTo(2);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = partyDetail!.page!.id!;
    Get.find<StatesController>().updatePageStatesTotalCount(partyDetail!.page!);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    );
  }

  ///volunteers listing on tap
  ///
  volunteers() {
    isParty.isTrue ? tabController?.animateTo(4) : tabController?.animateTo(3);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = partyDetail!.page!.id!;
    Get.find<StatesController>().updatePageStatesTotalCount(partyDetail!.page!);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    );
  }

  ///endorsed listing on tap
  ///
  endorsedOnTap() {
    isParty.isTrue ? tabController?.animateTo(2) : tabController?.animateTo(1);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = partyDetail!.page!.id!;
    Get.find<StatesController>().updatePageStatesTotalCount(partyDetail!.page!);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Endorsed.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    );
  }

  ///followers Listing On tap
  ///
  followersOnTap() {
    tabController?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = partyDetail!.page!.id!;
    Get.find<StatesController>().updatePageStatesTotalCount(partyDetail!.page!);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    );
  }

  ///endorsements Listing On tap
  ///
  endorsementsOnTap({bool? isPrivateView = true}) {
    isParty.isTrue ? tabController?.animateTo(1) : null;
    Get.find<StatesController>().currentId = partyDetail!.page!.id!;
    Get.find<StatesController>().updatePageStatesTotalCount(partyDetail!.page!);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followings.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Followers.name);
    Get.find<StatesController>().getStatesListing(partyDetail!.page!.id!,
        action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: isPrivateView,
    );
  }

  /*
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------------DATA ASSIGNMENTS TO EDIT/UPDATE --------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///Data Assignments to edit/update details
  ///
  dataAssignmentToEditUpdatePartyDetail() {
    try {
      localAddParty.value = AddPartyModel(partyDetails: PartyDetailModel());
      localAddParty.value.partyDetails.partyName = partyDetail?.name;
      localAddParty.value.partyDetails.address = partyDetail?.page?.address;
      if (partyDetail?.level != null) {
        localAddParty.value.partyDetails.partyLevel =
            Get.find<AppConfigController>()
                .getLevelObjectFromId(partyDetail!.level!.id!);
      }
      if (partyDetail?.state != null) {
        localAddParty.value.partyDetails.state = Get.find<AppConfigController>()
            .getStateObjectFromId(partyDetail!.state!.id!);
      }
      if (partyDetail?.state != null && partyDetail?.county != null) {
        localAddParty.value.partyDetails.county =
            Get.find<AppConfigController>().getCountyObjectFromStateAndCountyId(
                partyDetail!.state!.id!, partyDetail!.county!.id!);
      }
      localAddParty.value.partyDetails.about = partyDetail?.page?.about;
      localAddParty.value.partyDetails.missionStatement =
          partyDetail?.missionStatement;
      if (partyDetail?.partisanship != null) {
        if (partyDetail?.partisanship == 1) {
          localAddParty.value.partyDetails.partisanship = partisanship[0];
        } else {
          localAddParty.value.partyDetails.partisanship = partisanship[1];
        }
      }
      if (partyDetail?.ideology != null) {
        localAddParty.value.partyDetails.ideology =
            Get.find<AppConfigController>().getOrganizationIdeologyFromId(
                int.parse(partyDetail!.ideology!.id.toString()));
      }
      if (partyDetail?.ideologyId != null) {
        log("in ideology data assignment => ${partyDetail?.ideologyId}");
        localAddParty.value.partyDetails.ideology =
            Get.find<AppConfigController>().getOrganizationIdeologyFromId(
                int.parse(partyDetail!.ideologyId.toString()));
      }
      if (partyDetail?.type != null) {
        localAddParty.value.partyDetails.organizationType =
            Get.find<AppConfigController>().getOrganizationTypeFromId(
                int.parse(partyDetail!.type!.id.toString()));
      }
      if (partyDetail?.page?.partyAffiliationId != null) {
        localAddParty.value.partyDetails.partyAffiliation =
            Get.find<AppConfigController>().getAffiliationObjectFromId(
                int.parse(partyDetail!.page!.partyAffiliationId.toString()));
      } else {
        localAddParty.value.partyDetails.partyAffiliation =
            Get.find<AppConfigController>().partyAffiliations.first;
      }
    } catch (e) {
      log("Exception => ${e.toString()}");
    }
    update();
  }

  ///Data Assignments to edit/update contact info of party or organization
  ///
  dataAssignmentToEditUpdateContactInfo() {
    localAddParty.value = AddPartyModel(
        partyDetails: PartyDetailModel(),
        partyContactInfo: PartyContactInfoModel());
    localAddParty.value.partyDetails.partyName = partyDetail?.name;
    localAddParty.value.partyContactInfo?.officialWebsite =
        partyDetail?.page?.websiteLink;
    localAddParty.value.partyContactInfo?.fbLink =
        partyDetail?.page?.facebookLink;
    localAddParty.value.partyContactInfo?.twitterLink =
        partyDetail?.page?.twitterLink;
    localAddParty.value.partyContactInfo?.linkedinLink =
        partyDetail?.page?.linkedInLink;
    localAddParty.value.partyContactInfo?.ytLink =
        partyDetail?.page?.youtubeLink;
    localAddParty.value.partyContactInfo?.emails =
        partyDetail?.page?.email ?? [];
    localAddParty.value.partyContactInfo?.phone =
        partyDetail?.page?.phoneNumber ?? [];
    dataAssignmentToEmailFields(partyDetail?.page?.email ?? []);
    dataAssignmentToPhoneFields(partyDetail?.page?.phoneNumber ?? []);
    update();
  }

  ///data assignments to update party/organization emails or phone numbers
  ///
  dataAssignmentToEmailFields(List<String> emails) {
    emailLists = [];
    if (emails.isNotEmpty) {
      for (String email in emails) {
        addNewEmailField(initialText: email.trim());
      }
    }
  }

  ///data assignments to update party/organization emails or phone numbers
  ///
  dataAssignmentToPhoneFields(List<String> phones) {
    phoneList = [];
    if (phones.isNotEmpty) {
      for (String phone in phones) {
        addNewPhoneField(initialText: phone);
      }
    }
  }

  ///verification document data assignment to edit
  ///verification data
  ///
  dataAssignmentToEditUpdateVerificationDocument(
      VerificationModel verificationModel) {
    try {
      localVerificationModel.value.documentType =
          verificationModel.documentType ??
              VerificationDocumentsEnums.passport_id.name;
      localVerificationModel.value.documentValue =
          verificationModel.documentValue;
      localVerificationModel.value.id = verificationModel.id;
      localVerificationModel.value.pageId = verificationModel.pageId;
      localVerificationModel.value.comment = verificationModel.comment;
      localVerificationModel.value.status = verificationModel.status;
    } catch (e) {
      log("exception in => ${e.toString()}");
    }
    update();
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------PARTIES REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create party request
  ///
  Future<GeneralResponseModel?> createPartyRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      addPartyModel.partyContactInfo ??= PartyContactInfoModel();
      addPartyModel.partyContactInfo?.emails = [];
      addPartyModel.partyContactInfo?.phone = [];
      for (int i = 0; i < emailLists.length; i++) {
        if (emailLists[i].text.isNotEmpty) {
          addPartyModel.partyContactInfo?.emails?.add(emailLists[i].text);
        }
      }
      for (int i = 0; i < phoneList.length; i++) {
        if (phoneList[i].text.isNotEmpty && phoneList[i].text.length > 6) {
          addPartyModel.partyContactInfo?.phone?.add(phoneList[i].text);
        }
      }
      GeneralResponseModel? generalResponseModel =
          await PartyRepository().createPartyRepo(addPartyModel);
      if (generalResponseModel?.status?.success == true) {
        selectedPartyId.value = generalResponseModel!.data['id'];
        currentPageId.value = generalResponseModel.data['page']['id'];
        localAddParty.value.currentPartyId = selectedPartyId.value;
        Util.showToast(generalResponseModel.status!.message!);
        localAddParty.value.partyDetails = PartyDetailModel();
        localAddParty.value.partyContactInfo = PartyContactInfoModel();
        phoneList = [];
        addNewPhoneField();
        emailLists = [];
        addNewEmailField();
        localAddParty.value.is18YearsOld = false;
        localAddParty.value.isAmericanCitizen = false;
        Util.dismiss();
        Get.find<AppConfigController>()
            .getConfigDataRequest(getFromServer: true);
        myParties ??= [];
        myParties!
            .insert(0, GlobalVendorModel.fromJson(generalResponseModel.data));
        updateStep(currentStep.value + 1);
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
      log("Exception in create party => ${e.toString()}");
      Util.dismiss();
      return null;
    }
  }

  ///get parties listing added by me
  ///
  getMyPartiesListingRequest({bool? updatePage = false}) async {
    if (updatePage == true) {
      myPartiesPaginationModel.currentPage =
          myPartiesPaginationModel.currentPage! + 1;
    }
    GeneralResponseModel? generalResponseModel = await PartyRepository()
        .getMyPartiesRepo(
            queryParams: ApiHelper.getQueryParamsWithCustomPage(
                myPartiesPaginationModel.currentPage!));
    if (generalResponseModel?.status?.success == true) {
      if (myPartiesPaginationModel.currentPage == 1) {
        myParties = List<GlobalVendorModel>.from(generalResponseModel?.data
            .map((e) => GlobalVendorModel.fromJson(e))).toList();
      } else {
        myParties ??= [];
        myParties!.addAll(List<GlobalVendorModel>.from(generalResponseModel
            ?.data
            .map((e) => GlobalVendorModel.fromJson(e))).toList());
      }
      myPartiesPaginationModel = generalResponseModel!.globalPaginationModel!;
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    myParties ??= [];
    update();
  }

  ///get party detail request
  ///
  getPartyDetailRequest(int id, {bool? isPrivate = false}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await PartyRepository().getPartyDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        partyDetail =
            GlobalPartyDetailModel.fromJson(generalResponseModel?.data);
        selectedPartyId.value = partyDetail!.id!;
        currentPageId.value = partyDetail!.page?.id ?? 0;
        if (isPrivate!) {
          myPartyDetails =
              GlobalPartyDetailModel.fromJson(generalResponseModel?.data);
        }
        checkForDetailList(partyDetail);
        getAssociatedPoliticiansListingRequest(partyDetail!.id!);
        update();
        getPartyOrgTimelineListing(partyDetail!.page!.id!,
            isPrivate: isPrivate);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        partyDetail = GlobalPartyDetailModel();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        partyDetail = GlobalPartyDetailModel();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      partyDetail = GlobalPartyDetailModel();
      log("party detail exception => ${e.toString()}");
    }
    update();
  }

  ///upload party profile and banner images
  ///
  Future<GeneralResponseModel?> uploadProfileAndBannerImagesRequest(
      AddPartyModel addPartyModel,
      {String type = "Political Party",
      bool? fromProfile = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .uploadProfileOrBannerImagesRepo(
              addPartyModel.currentPartyId!.toString(),
              addPartyModel.profilePhoto,
              addPartyModel.coverPhoto,
              type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        addUpProfileOrBannerImagesForPartyOrOrganization(
            generalResponseModel, type, fromProfile!);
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
      log("Exception in upload profile or banner image request => ${e.toString()}");
      Util.dismiss();
      return null;
    }
  }

  ///get following parties listing
  ///
  getFollowingPartiesListing(int id,
      {String? type, bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      currentPage = followingPartiesPagination.currentPage! + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper()
              .getCustomStatesListingParams(
                  action: StatesEnums.Followings.name,
                  type: PageTypeEnums.User.name,
                  actionType:
                      PageTypeEnums.Political_Party.name.replaceAll("_", " "),
                  id: id,
                  page: currentPage,
                  perPage: 15));
      update();
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          followingParties ??= [];
          followingParties?.addAll(
              List<Following>.from(generalResponseModel?.data)
                  .map((e) => Following.fromJson(e))
                  .toList());
        } else {
          followingParties = List<Following>.from(
                  generalResponseModel?.data.map((e) => Following.fromJson(e)))
              .toList();
        }
        followingPartiesPagination =
            generalResponseModel?.globalPaginationModel ??
                GlobalPaginationModel();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get following parties listing request => ${e.toString()}");
    }
    followingParties ??= [];
  }

  ///get Party/organization timeline listing
  ///
  ///get timeline listing
  ///
  getPartyOrgTimelineListing(int id,
      {bool? updatePage = false, isPrivate = false}) async {
    GeneralResponseModel? generalResponseModel = await CommonApiController()
        .getTimelineRequestForAllTypeOfPages(id,
            updatePage: updatePage,
            pageNumber:
                updatePage! ? ((timelinePagination.currentPage ?? 0) + 1) : 1,
            isPublic: isPrivate == true ? 0 : 1);
    if (generalResponseModel != null) {
      if (generalResponseModel.data != null) {
        if (updatePage) {
          timelineListing ??= [];
          timelineListing!.addAll(List<GlobalTimelineModel>.from(
                  generalResponseModel.data
                      .map((element) => GlobalTimelineModel.fromJson(element)))
              .toList());
          if (isPrivate!) {
            myTimelineListing ??= [];
            myTimelineListing!.addAll(List<GlobalTimelineModel>.from(
                    generalResponseModel.data.map(
                        (element) => GlobalTimelineModel.fromJson(element)))
                .toList());
          }
        } else {
          timelineListing = List<GlobalTimelineModel>.from(generalResponseModel
                  .data
                  .map((element) => GlobalTimelineModel.fromJson(element)))
              .toList();
          if (isPrivate!) {
            myTimelineListing = List<GlobalTimelineModel>.from(
                    generalResponseModel.data.map(
                        (element) => GlobalTimelineModel.fromJson(element)))
                .toList();
          }
        }
        if (isPrivate!) {
          myTimelinePagination = generalResponseModel.globalPaginationModel ??
              GlobalPaginationModel();
        }
        timelinePagination = generalResponseModel.globalPaginationModel ??
            GlobalPaginationModel();
      }
      timelineListing ??= [];
      myTimelineListing ??= [];
      update();
    }
  }

  ///get associated politicians lsiting
  ///

  getAssociatedPoliticiansListingRequest(int partyId,
      {bool? updatePage = false}) async {
    if (updatePage == true) {
      associatedPoliticiansPag.currentPage =
          associatedPoliticiansPag.currentPage! + 1;
    }
    GeneralResponseModel? generalResponseModel = await PartyRepository()
        .getAssociatePolitician(
            queryParams: ApiHelper.getQueryParamsWithCustomPage(
                associatedPoliticiansPag.currentPage!,
                partyAffiliationId: partyId.toString()));
    if (generalResponseModel?.status?.success == true) {
      if (associatedPoliticiansPag.currentPage == 1) {
        associatedPoliticians = List<page.Page>.from(
                generalResponseModel?.data.map((e) => page.Page.fromJson(e)))
            .toList();
      } else {
        associatedPoliticians ??= [];
        associatedPoliticians!.addAll(List<page.Page>.from(
                generalResponseModel?.data.map((e) => page.Page.fromJson(e)))
            .toList());
      }
      associatedPoliticiansPag = generalResponseModel!.globalPaginationModel!;
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    associatedPoliticians ??= [];
    update();
  }

  ///update party detail request
  ///
  Future<GeneralResponseModel?> updatePartyDetailsRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await PartyRepository().updatePartyDetailsRepo(addPartyModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddParty.value.partyDetails = PartyDetailModel();
        getPartyDetailRequest(selectedPartyId.value, isPrivate: true);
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
      Util.dismiss();
      return null;
    }
  }

  ///update party contact info request
  ///
  Future<GeneralResponseModel?> updatePartyContactInfoRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      addPartyModel.partyContactInfo ??= PartyContactInfoModel();
      addPartyModel.partyContactInfo?.emails = [];
      addPartyModel.partyContactInfo?.phone = [];
      for (int i = 0; i < emailLists.length; i++) {
        if (emailLists[i].text.isNotEmpty) {
          addPartyModel.partyContactInfo?.emails?.add(emailLists[i].text);
        }
      }
      for (int i = 0; i < phoneList.length; i++) {
        if (phoneList[i].text.isNotEmpty && phoneList[i].text.length > 6) {
          addPartyModel.partyContactInfo?.phone?.add(phoneList[i].text);
        }
      }
      GeneralResponseModel? generalResponseModel =
          await PartyRepository().updatePartyContactInfoRequest(addPartyModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddParty.value.partyDetails = PartyDetailModel();
        getPartyDetailRequest(selectedPartyId.value, isPrivate: true);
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
      Util.dismiss();
      return null;
    }
  }

/*
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
  //---------------------------ORGANIZATION REPO/API FUNCTIONS--------------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create organization request
  ///
  Future<GeneralResponseModel?> createOrganizationRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      addPartyModel.partyContactInfo ??= PartyContactInfoModel();
      addPartyModel.partyContactInfo?.emails = [];
      addPartyModel.partyContactInfo?.phone = [];
      for (int i = 0; i < emailLists.length; i++) {
        if (emailLists[i].text.isNotEmpty) {
          addPartyModel.partyContactInfo?.emails?.add(emailLists[i].text);
        }
      }
      for (int i = 0; i < phoneList.length; i++) {
        if (phoneList[i].text.isNotEmpty && phoneList[i].text.length > 6) {
          addPartyModel.partyContactInfo?.phone?.add(phoneList[i].text);
        }
      }
      GeneralResponseModel? generalResponseModel =
          await OrganizationRepository().createOrganizationRepo(addPartyModel);
      if (generalResponseModel?.status?.success == true) {
        selectedPartyId.value = generalResponseModel!.data['id'];
        currentPageId.value = generalResponseModel.data['page']['id'];
        localAddParty.value.currentPartyId = selectedPartyId.value;
        Util.showToast(generalResponseModel.status!.message!);
        localAddParty.value.partyContactInfo = PartyContactInfoModel();
        localAddParty.value.is18YearsOld = false;
        localAddParty.value.isAmericanCitizen = false;
        Util.dismiss();
        myOrganizations ??= [];
        GlobalVendorModel? organization =
            GlobalVendorModel.fromJson(generalResponseModel.data);
        organization.page ??= page.Page();
        organization.page?.address = addPartyModel.partyDetails.address;
        localAddParty.value.partyDetails = PartyDetailModel();
        myOrganizations!.insert(0, organization);
        updateStep(currentStep.value + 1);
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
      log("Exception in create party => ${e.toString()}");
      Util.dismiss();
      return null;
    }
  }

  ///get organizations listing added by me
  ///
  getMyOrganizationsListingRequest({bool updatePage = false}) async {
    if (updatePage == true) {
      myOrganizationPaginationModel.currentPage =
          myOrganizationPaginationModel.currentPage! + 1;
    }
    GeneralResponseModel? generalResponseModel = await OrganizationRepository()
        .getMyOrganizationsRepo(
            queryParams: ApiHelper.getQueryParamsWithCustomPage(
                myOrganizationPaginationModel.currentPage!));
    if (generalResponseModel?.status?.success == true) {
      if (myOrganizationPaginationModel.currentPage == 1) {
        myOrganizations = List<GlobalVendorModel>.from(generalResponseModel
            ?.data
            .map((e) => GlobalVendorModel.fromJson(e))).toList();
      } else {
        myOrganizations ??= [];
        myOrganizations!.addAll(List<GlobalVendorModel>.from(
            generalResponseModel?.data
                .map((e) => GlobalVendorModel.fromJson(e))).toList());
      }
      myOrganizationPaginationModel =
          generalResponseModel!.globalPaginationModel!;
      update();
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }

  ///get organization detail request
  ///
  getOrganizationDetailRequest(int id, {bool? isPrivate = false}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await OrganizationRepository().getOrganizationDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        partyDetail =
            GlobalPartyDetailModel.fromJson(generalResponseModel?.data);
        selectedPartyId.value = partyDetail!.id!;
        currentPageId.value = partyDetail!.page!.id!;
        if (isPrivate!) {
          myPartyDetails =
              GlobalPartyDetailModel.fromJson(generalResponseModel?.data);
        }
        checkForDetailList(partyDetail);
        update();
        getPartyOrgTimelineListing(partyDetail!.page!.id!,
            isPrivate: isPrivate);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        partyDetail = GlobalPartyDetailModel();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        partyDetail = GlobalPartyDetailModel();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      partyDetail = GlobalPartyDetailModel();
      log("organization detail exception => ${e.toString()}");
    }
    update();
  }

  ///function to check for detail list
  ///
  checkForDetailList(GlobalPartyDetailModel? partyDetailModel) {
    detailList = [];
    if (partyDetailModel?.page?.about != null) {
      detailList.add([AppTexts.about, partyDetail!.page!.about!]);
    }
    if (partyDetailModel?.ideologyId != null) {
      detailList.add([
        AppTexts.ideology,
        Get.find<AppConfigController>().getIdeologyNameFromId(
                int.parse(partyDetailModel!.ideologyId!)) ??
            ""
      ]);
    }
    if (partyDetailModel?.missionStatement != null) {
      detailList
          .add([AppTexts.missionStatement, partyDetail!.missionStatement]);
    }
  }

  ///update organization detail request
  ///
  Future<GeneralResponseModel?> updateOrganizationDetailsRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await OrganizationRepository()
              .updateOrganizationDetailsRepo(addPartyModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddParty.value.partyDetails = PartyDetailModel();
        getOrganizationDetailRequest(selectedPartyId.value, isPrivate: true);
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
      Util.dismiss();
      return null;
    }
  }

  ///update organization contacts info request
  ///
  Future<GeneralResponseModel?> updateOrganizationContactsInfoRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      addPartyModel.partyContactInfo ??= PartyContactInfoModel();
      addPartyModel.partyContactInfo?.emails = [];
      addPartyModel.partyContactInfo?.phone = [];
      for (int i = 0; i < emailLists.length; i++) {
        if (emailLists[i].text.isNotEmpty) {
          addPartyModel.partyContactInfo?.emails?.add(emailLists[i].text);
        }
      }
      for (int i = 0; i < phoneList.length; i++) {
        if (phoneList[i].text.isNotEmpty && phoneList[i].text.length > 6) {
          addPartyModel.partyContactInfo?.phone?.add(phoneList[i].text);
        }
      }
      GeneralResponseModel? generalResponseModel =
          await OrganizationRepository()
              .updateOrganizationContactInfoRequest(addPartyModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddParty.value.partyContactInfo = PartyContactInfoModel();
        emailLists.clear();
        phoneList.clear();
        getOrganizationDetailRequest(selectedPartyId.value, isPrivate: true);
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
      log("exception in update contact info");
      Util.dismiss();
      return null;
    }
  }

  /// add/update verification documents
  ///
  Future<GeneralResponseModel?> addUpdateVerificationDocumentsRequest(
      VerificationModel verificationModel,
      {bool? isUpdate = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel = await CommonRepository()
        .addUpdateVerificationDocumentsRepo(verificationModel,
            isUpdate: isUpdate);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      localVerificationModel.value = VerificationModel(
          documentType: VerificationDocumentsEnums.passport_id.name);
      Util.dismiss();
      update();
      if (isUpdate!) {
        Get.back();
      } else {
        Get.toNamed(routeAddPartySubmit);
      }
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

  ///delete page request for party or organization
  ///
  deletedPageRequest(int id, String type, {bool? isParty = true}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deletePageRepo(id, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(
            "${partyDetail!.page!.displayName!} ${AppTexts.pageDeleted}");
        Util.dismiss();
        Future.delayed(const Duration(seconds: 1), () {
          Get.back();
          Get.back();
        });
        if (isParty!) {
          myParties!.removeWhere((element) => element.id == id);
        } else {
          myOrganizations!.removeWhere((element) => element.id == id);
        }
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
      Util.dismiss();
      log("Exception in delete page request => ${e.toString()}");
    }
  }

  ///get following organizations listing
  ///
  getFollowingOrganizationsListing(int id,
      {String? type, bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      currentPage = followingOrganizationsPagination.currentPage! + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper()
              .getCustomStatesListingParams(
                  action: StatesEnums.Followings.name,
                  type: PageTypeEnums.User.name,
                  actionType: PageTypeEnums.Organization.name,
                  id: id,
                  page: currentPage,
                  perPage: 15));
      update();
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          followingOrganizations ??= [];
          followingOrganizations?.addAll(
              List<Following>.from(generalResponseModel?.data)
                  .map((e) => Following.fromJson(e))
                  .toList());
        } else {
          followingOrganizations = List<Following>.from(
                  generalResponseModel?.data.map((e) => Following.fromJson(e)))
              .toList();
        }
        followingOrganizationsPagination =
            generalResponseModel?.globalPaginationModel ??
                GlobalPaginationModel();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get following organizations => ${e.toString()}");
    }
    followingOrganizations ??= [];
  }
}
