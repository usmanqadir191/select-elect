import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_party_detail_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
import 'package:select_elect/model/local/add_vendor/vendor_detail_model.dart';
import 'package:select_elect/repositories/media_upload_repository.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';
import 'package:select_elect/utils/util.dart';

class VendorController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  RxInt currentStep = 1.obs;
  Rx<VerificationModel> verificationModel = VerificationModel().obs;
  Rx<AddVendorModel> localAddVendor = AddVendorModel().obs;
  RxBool isAboutShowMore = false.obs;

  ///scrolling controllers
  ///
  ScrollController? scrollController = ScrollController();
  ScrollController? myVendorsScrollController = ScrollController();

  ///form keys
  ///
  GlobalKey<FormState> vendorDetailsFormKey = GlobalKey();
  GlobalKey<FormState> vendorContactInfoFormKey = GlobalKey();

  ///global variables and objects to hold data that
  ///we are getting from APIs or using or multiple screens
  List<GlobalVendorModel>? myVendors;
  GlobalPartyDetailModel? vendorOrBusinessDetail;
  RxInt? currentVendorId = 0.obs;

  ///my vendors pagination objects
  GlobalPaginationModel myVendorPagination = GlobalPaginationModel();

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    getVendorsListingRequest();
    addListenerToMyVendorsScrolling();
    super.onInit();
  }

  onDispose() {}

  ///add listener to scrolling controllers
  ///

  ///add listener to my vendors
  ///scrolling controller
  ///
  addListenerToMyVendorsScrolling() {
    myVendorsScrollController!.addListener(() {
      log("in listener");
      if (myVendorsScrollController!.position.maxScrollExtent ==
          myVendorsScrollController!.position.pixels) {
        log("in if");
        if (myVendorPagination.currentPage! < myVendorPagination.lastPage!) {
          log("in inner if");
          getVendorsListingRequest(updatePage: true);
        }
      }
    });
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  String? checkForAddVendorState() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      if (localAddVendor.value.coverPhoto == null &&
          localAddVendor.value.profilePhoto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 4) {
      return AppTexts.submit;
    }

    return null;
  }

  updateIsAboutShowMore(bool value) {
    isAboutShowMore.value = value;
    update();
  }

  updateStatInfoTab(int index) {
    tabController!.index = index;
    update();
  }

  ///update vendor details to locale model
  ///save party contact info to locale model
  ///
  addUpVendorDetailToLocal(dynamic value, VendorDetailEnums vendorDetailEnums) {
    localAddVendor.value.vendorDetailModel ??= VendorDetailModel();
    switch (vendorDetailEnums) {
      case VendorDetailEnums.name:
        localAddVendor.value.vendorDetailModel?.vendorName = value;
        update();
        break;
      case VendorDetailEnums.address:
        localAddVendor.value.vendorDetailModel?.address = value;
        update();
        break;
      case VendorDetailEnums.unionShop:
        localAddVendor.value.vendorDetailModel?.isUnionShop = value;
        update();
        break;
      case VendorDetailEnums.about:
        localAddVendor.value.vendorDetailModel?.about = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $vendorDetailEnums----->");
        }
    }
  }

  ///update vendor details to locale model
  ///save party contact info to locale model
  ///
  addUpVendorContactInfoToLocal(
      dynamic value, VendorContactInfoEnums vendorContactInfoEnums) {
    localAddVendor.value.vendorContactInfo ??= PartyContactInfoModel();
    switch (vendorContactInfoEnums) {
      case VendorContactInfoEnums.officialWebsite:
        localAddVendor.value.vendorContactInfo?.officialWebsite = value;
        update();
        break;
      case VendorContactInfoEnums.facebookLink:
        localAddVendor.value.vendorContactInfo?.fbLink = value;
        update();
        break;
      case VendorContactInfoEnums.twitterLink:
        localAddVendor.value.vendorContactInfo?.twitterLink = value;
        update();
        break;
      case VendorContactInfoEnums.linkedInLink:
        localAddVendor.value.vendorContactInfo?.linkedinLink = value;
        update();
        break;
      case VendorContactInfoEnums.youtubeLink:
        localAddVendor.value.vendorContactInfo?.ytLink = value;
        update();
        break;
      case VendorContactInfoEnums.email:
        if (value != null && value.isNotEmpty) {
          localAddVendor.value.vendorContactInfo?.emails ??= [];
          localAddVendor.value.vendorContactInfo?.emails = [value];
          update();
        }
        break;
      case VendorContactInfoEnums.phone:
        if (value != null && value.isNotEmpty) {
          localAddVendor.value.vendorContactInfo?.phone ??= [];
          localAddVendor.value.vendorContactInfo?.phone = [value];
          update();
        }
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $vendorContactInfoEnums¬----->");
        }
    }
  }

  ///validate party details form
  ///
  bool validateVendorDetailsForm() {
    if (vendorDetailsFormKey.currentState!.validate()) {
      vendorDetailsFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  ///validate party contact form
  ///
  bool validateVendorContactInfoForm() {
    if (vendorContactInfoFormKey.currentState!.validate()) {
      vendorContactInfoFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------------DATA ASSIGNMENTS TO EDIT DETAILS--------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  dataAssignmentsToEditVendorOrBusinessDetails() {}

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------VENDORS REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create party request
  ///
  Future<GeneralResponseModel?> createVendorRequest(
      AddVendorModel addVendorModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().createVendorRepo(addVendorModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddVendor.value.vendorDetailModel = VendorDetailModel();
        localAddVendor.value.vendorContactInfo = PartyContactInfoModel();
        localAddVendor.value.is18YearsOld = false;
        localAddVendor.value.isAmericanCitizen = false;
        localAddVendor.value.selectedVendorId = generalResponseModel.data['id'];
        currentVendorId?.value = generalResponseModel.data['id'];
        Util.dismiss();
        updateStep(currentStep.value + 1);
        getVendorsListingRequest();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
        return null;
      }
      return null;
    } catch (e) {
      Util.dismiss();
      return null;
    }
  }

  ///get vendors/businesses listing
  ///
  getVendorsListingRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true) {
        myVendorPagination.currentPage = myVendorPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await VendorRepository()
          .getMyVendorsRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  myVendorPagination.currentPage!));
      if (generalResponseModel?.status?.success == true) {
        if (myVendorPagination.currentPage != 1) {
          myVendors?.addAll(List<GlobalVendorModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalVendorModel.fromJson(e))).toList());
        } else {
          myVendors = List<GlobalVendorModel>.from(generalResponseModel?.data
              .map((e) => GlobalVendorModel.fromJson(e))).toList();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          myVendorPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get vendors => ${e.toString()}");
    }
    myVendors ??= [];
    update();
  }

  ///get vendor/business detail request
  ///
  getVendorOrBusinessDetailRequest(int id) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().getVendorOrBusinessDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        vendorOrBusinessDetail =
            GlobalPartyDetailModel.fromJson(generalResponseModel?.data);
        //checkForDetailList(partyDetail);
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        vendorOrBusinessDetail = GlobalPartyDetailModel();

        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        vendorOrBusinessDetail = GlobalPartyDetailModel();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      vendorOrBusinessDetail = GlobalPartyDetailModel();
      log("vendor or business detail exception => ${e.toString()}");
    }
    update();
  }

  ///upload vendor profile and banner images
  ///
  Future<GeneralResponseModel?> uploadProfileAndBannerImagesRequest(
      AddVendorModel addVendorModel,
      {String type = "Vendor"}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await MediaUploadRepository()
          .uploadProfileOrBannerImagesRepo(
              addVendorModel.selectedVendorId!.toString(),
              addVendorModel.profilePhoto,
              addVendorModel.coverPhoto,
              type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
        updateStep(currentStep.value + 1);
        update();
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
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }
}
