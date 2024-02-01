import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_party_detail_model.dart';
import 'package:select_elect/model/global/global_product_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/page.dart' as page;
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
import 'package:select_elect/model/local/add_vendor/business_search_model.dart';
import 'package:select_elect/model/local/add_vendor/product/local_add_product.dart';
import 'package:select_elect/model/local/add_vendor/product/local_product_search_model.dart';
import 'package:select_elect/model/local/add_vendor/vendor_detail_model.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
import 'package:select_elect/utils/util.dart';
import 'package:textfield_tags/textfield_tags.dart';

class VendorController extends GetxController with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  RxInt currentStep = 1.obs;
  Rx<VerificationModel> localVerificationModel =
      VerificationModel(documentType: VerificationDocumentsEnums.passport_id.name).obs;
  Rx<AddVendorModel> localAddVendor = AddVendorModel().obs;
  RxBool isAboutShowMore = false.obs;
  RxBool isUnionShop = false.obs;
  TextfieldTagsController? tagController;
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();

  ///scrolling controllers
  ///
  ScrollController? scrollController = ScrollController();
  ScrollController? myVendorsScrollController = ScrollController();
  ScrollController? followingVendorsScrollController = ScrollController();

  ///form keys
  ///
  GlobalKey<FormState> vendorDetailsFormKey = GlobalKey();
  GlobalKey<FormState> vendorContactInfoFormKey = GlobalKey();

  ///timeline objects
  ///
  GlobalPaginationModel timelinePagination = GlobalPaginationModel();
  GlobalPaginationModel myTimelinePagination = GlobalPaginationModel();
  List<GlobalTimelineModel>? myTimelineListing;
  List<GlobalTimelineModel>? timelinePosts = [];
  ScrollController timelineScrollController = ScrollController();

  ///global variables and objects to hold data that
  ///we are getting from APIs or using or multiple screens
  UserGlobal? lastUnFollowedObject;
  List<GlobalVendorModel>? myVendors;
  List<GlobalVendorModel>? myBusinessSearch;
  List<UserGlobal>? followingVendors;
  GlobalPartyDetailModel? vendorOrBusinessDetail;
  RxInt? currentVendorId = 0.obs;
  RxInt? currentPageId = 0.obs;

  ///my vendors pagination objects
  GlobalPaginationModel myVendorPagination = GlobalPaginationModel();
  GlobalPaginationModel followingVendorPagination = GlobalPaginationModel();

  ///city list-
  List<GlobalCityModel> cityList = [];

  /// Business  Search
  Rx<BusinessSearchModel> businessSearchModel = BusinessSearchModel().obs;
  GlobalPaginationModel businessSearchPagination = GlobalPaginationModel();
  ScrollController? businessSearchController = ScrollController();

  ///Product - Listing - search - controller
  Rx<LocalAddProduct> localCreateProduct = LocalAddProduct().obs;
  RxBool isProductAddToCart = false.obs;
  RxInt productCounter = 0.obs;
  List<GlobalProductModel>? globalProductList;
  RxList<GlobalProductModel> globalTopProductList = <GlobalProductModel>[].obs;
  List<GlobalProductModel>? globalSearchProductList;
  GlobalProductModel? productDetail;
  GlobalPaginationModel productPagination = GlobalPaginationModel();
  GlobalPaginationModel productSearchPagination = GlobalPaginationModel();
  RxList<GlobalCategoryModel> globalCategoryList = <GlobalCategoryModel>[].obs;
  RxList<GlobalCategoryModel> globalSubCategoryList = <GlobalCategoryModel>[].obs;
  ScrollController myProductController = ScrollController();
  ScrollController myProductSearchController = ScrollController();
  RxBool descriptionSeeLess = false.obs;
  List<GlobalCategoryModel> subCategoryList = [];
  Rx<LocalProductSearchModel> localProductSearch = LocalProductSearchModel().obs;
  RxBool isLoading = false.obs;
  RxString showProduct = "all".obs;

  TextEditingController productSearchText = TextEditingController();
  TextEditingController businessSearchText = TextEditingController();

  @override
  void onInit() {
    lastUnFollowedObject = null;
    tabController = TabController(length: 2, vsync: this);
    tagController = TextfieldTagsController();
    getVendorsListingRequest();
    getFollowingVendorsListing(Get.find<UserController>().userModel.value.id!);
    addListenerToMyVendorsScrolling();
    addListenerToFollowingVendorsScrolling();
    addListenerToMyVendorProductScrolling();
    addListenerToProductSearchScrolling();
    addListenerBusinessTimeline();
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
      if (myVendorsScrollController!.position.maxScrollExtent ==
          myVendorsScrollController!.position.pixels) {
        if (myVendorPagination.currentPage! < myVendorPagination.lastPage!) {
          getVendorsListingRequest(updatePage: true);
        }
      }
    });
  }

  /// Listener for Business -Product scrolling
  /// Scrolling Controller - Infinite Scroll
  ///
  addListenerToMyVendorProductScrolling() {
    myProductController.addListener(() {
      if (myProductController.position.maxScrollExtent == myProductController.position.pixels) {
        if (productPagination.currentPage! < productPagination.lastPage!) {
          getProductListApi(
              businessId: vendorOrBusinessDetail!.page!.user!.id!.toString(), updatePage: true);
        }
      }
    });
  }

  ///add listener to following vendors listing
  ///scrolling controller
  ///
  addListenerToFollowingVendorsScrolling() {
    myVendorsScrollController!.addListener(() {
      if (followingVendorsScrollController!.position.maxScrollExtent ==
          followingVendorsScrollController!.position.pixels) {
        if (followingVendorPagination.currentPage! < followingVendorPagination.lastPage!) {
          getVendorsListingRequest(updatePage: true);
        }
      }
    });
  }

  /// Infinite scroll listener to search product
  addListenerToProductSearchScrolling() {
    myProductSearchController.addListener(() {
      if (myProductSearchController.position.maxScrollExtent ==
          myProductSearchController.position.pixels) {
        if (productSearchPagination.currentPage! < productSearchPagination.lastPage!) {
          searchFromProducts(
            updatePage: true,
          );
        }
      }
    });
  }

  /// Infinite scroll listener to business's timeline
  addListenerBusinessTimeline() {
    timelineScrollController.addListener(() {
      if (timelineScrollController.position.maxScrollExtent ==
          timelineScrollController.position.pixels) {
        if (timelinePagination.currentPage! < timelinePagination.lastPage!) {
          getBusinessTimelineListing(vendorOrBusinessDetail!.page!.user!.id!,
              updatePage: true,
              isPrivate: vendorOrBusinessDetail!.page!.user!.id! ==
                  Get.find<UserController>().userModel.value.id);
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

  updateDescriptionSeeLess(bool value) {
    descriptionSeeLess.value = value;
    update();
  }

  String? checkForAddVendorState() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      if (localAddVendor.value.coverPhoto == null && localAddVendor.value.profilePhoto == null) {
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

  ///contact info heading visibility function
  ///
  contactInfoHeadingVisibility(GlobalPartyDetailModel vendorDetails) {
    if ((vendorDetails.page?.email?.isNotEmpty ?? false) &&
            (vendorDetails.page!.email![0].isNotEmpty) ||
        (vendorDetails.page?.phoneNumber?.isNotEmpty ?? false) &&
            (vendorDetails.page!.phoneNumber![0].isNotEmpty) ||
        (vendorDetails.page?.websiteLink?.isNotEmpty ?? false) ||
        (vendorDetails.page?.facebookLink?.isNotEmpty ?? false) ||
        (vendorDetails.page?.linkedInLink?.isNotEmpty ?? false) ||
        (vendorDetails.page?.twitterLink?.isNotEmpty ?? false) ||
        (vendorDetails.page?.youtubeLink?.isNotEmpty ?? false)) {
      return true;
    } else {
      return false;
    }
  }

  ///function to check for party affiliation name
  ///
  checkForPartyAffiliationName(UserGlobal user) {
    if (user.page != null && user.page?.partyAffiliationId != null) {
      return Get.find<AppConfigController>().getPartyNameFromId(user.page?.partyAffiliationId);
    } else if (user.partyAffiliationId != null) {
      return Get.find<AppConfigController>().getPartyNameFromId(user.partyAffiliationId!);
    } else {
      return null;
    }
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
      case VendorDetailEnums.cityId:
        localAddVendor.value.vendorDetailModel?.cityId = value.id;
        localAddVendor.value.vendorDetailModel?.city = value;
        update();
        break;
      case VendorDetailEnums.stateId:
        localAddVendor.value.vendorDetailModel?.stateId = value.id;
        localAddVendor.value.vendorDetailModel?.state = value;
        update();
        break;
      case VendorDetailEnums.services:
        try {
          localAddVendor.value.vendorDetailModel?.servicesTag ??= [];
          localAddVendor.value.vendorDetailModel?.servicesTag?.add(value);
        } catch (e) {
          log("Exception in saving tag to local => ${e.toString()}");
        }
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
  addUpVendorContactInfoToLocal(dynamic value, VendorContactInfoEnums vendorContactInfoEnums) {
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
      case VendorContactInfoEnums.address:
        localAddVendor.value.vendorContactInfo?.address = value;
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

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelinePosts!.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelinePosts?[index].isExpanded = true;
    }
    update();
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelinePosts!.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelinePosts?[index].isExpanded = false;
    }
    update();
  }

  ///function to return item count for post media
  ///
  returnItemCountForPostMedia() {
    if ((localCreateProduct.value.productMedia?.length ?? 0) +
            (localCreateProduct.value.previousMedia?.length ?? 0) <
        5) {
      return ((localCreateProduct.value.productMedia?.length ?? 0) +
          (localCreateProduct.value.previousMedia?.length ?? 0) +
          1);
    } else {
      return ((localCreateProduct.value.productMedia?.length ?? 0) +
          (localCreateProduct.value.previousMedia?.length ?? 0));
    }
  }

  ///function to display image from new media or old media list
  ///
  functionToDisplayMediaFromPreviousListOrCurrentMediaList(int index) {
    if ((localCreateProduct.value.previousMedia?.length ?? 0) > index) {
      return true;
    } else {
      return false;
    }
  }

  ///change cover picture on tap
  ///
  pickCoverPicture() {
    localAddVendor.value = AddVendorModel();
    localAddVendor.value.selectedVendorId = currentVendorId!.value;
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false).then((value) async {
        if (value != null) {
          localAddVendor.value.coverPhoto = await Util().cropImage(value[0], true, false);
          update();
          // localAddVendor.value.coverPhoto = File(value[0].path);
          if (localAddVendor.value.coverPhoto != null) {
            uploadProfileAndBannerImagesRequest(localAddVendor.value, fromProfile: true);
          }
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false).then((value) async {
        if (value != null) {
          localAddVendor.value.coverPhoto = await Util().cropImage(value[0], true, false);

          // localAddVendor.value.coverPhoto = File(value[0].path);
          if (localAddVendor.value.coverPhoto != null) {
            uploadProfileAndBannerImagesRequest(localAddVendor.value, fromProfile: true);
          }
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          currentVendorId!.value, 0, 1, PageTypeEnums.Business);
    });
  }

  ///change profile picture on tap
  ///
  pickProfilePicture() {
    localAddVendor.value = AddVendorModel();
    Util.editProfilePicture(AppTexts.editProfilePicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false).then((value) async {
        if (value != null) {
          localAddVendor.value.profilePhoto = await Util().cropImage(value[0], false, true);

          //   localAddVendor.value.profilePhoto = File(value[0].path);
          localAddVendor.value.selectedVendorId = currentVendorId!.value;
          update();
          if (localAddVendor.value.profilePhoto != null) {
            uploadProfileAndBannerImagesRequest(localAddVendor.value, fromProfile: true);
          }
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false).then((value) async {
        if (value != null) {
          localAddVendor.value.profilePhoto = await Util().cropImage(value[0], false, true);

          //  localAddVendor.value.profilePhoto = File(value[0].path);
          localAddVendor.value.selectedVendorId = currentVendorId!.value;
          if (localAddVendor.value.profilePhoto != null) {
            uploadProfileAndBannerImagesRequest(localAddVendor.value, fromProfile: true);
          }
          // uploadProfileAndBannerImagesRequest(localAddVendor.value, fromProfile: true);
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          currentVendorId!.value, 1, 0, PageTypeEnums.Business);
    });
  }

  ///update profile image of a vendor/business
  ///
  addUpProfileImageVendor(int userId, String profileImageUrl) {
    try {
      int? index = myVendors?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalVendorModel? organization = myVendors![index];
        organization.page ??= page.Page();
        organization.page?.profileImage = profileImageUrl;
        myVendors?.removeAt(index);
        myVendors?.insert(index, organization);
      }
    } catch (e) {
      log("exception in add up profile image for vendor/business");
    }

    update();
  }

  ///remove profile image of a vendor/business
  ///
  removeProfileImageVendor(int userId) {
    try {
      int? index = myVendors?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalVendorModel? organization = myVendors![index];
        organization.page ??= page.Page();
        organization.page?.profileImage = null;
        myVendors?.removeAt(index);
        myVendors?.insert(index, organization);
      }
    } catch (e) {
      log("exception in remove profile image for vendor/business");
    }

    update();
  }

  ///update banner image of a organization
  ///
  addUpBannerImageVendor(int userId, String bannerImageUrl) {
    try {
      int? index = myVendors?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalVendorModel? organization = myVendors![index];
        organization.page ??= page.Page();
        organization.page?.bannerImage = bannerImageUrl;
        myVendors?.removeAt(index);
        myVendors?.insert(index, organization);
      }
    } catch (e) {
      log("exception in add up banner image for vendor/business");
    }
    update();
  }

  ///remove banner image of a organization
  ///
  removeBannerImageVendor(int userId) {
    try {
      int? index = myVendors?.indexWhere((element) => element.id == userId);
      if (index != null) {
        GlobalVendorModel? organization = myVendors![index];
        organization.page ??= page.Page();
        organization.page?.bannerImage = null;
        myVendors?.removeAt(index);
        myVendors?.insert(index, organization);
      }
    } catch (e) {
      log("exception in remove banner image for vendor/business");
    }
    update();
  }

  ///add up profile or banner images for vendor/business
  ///
  addUpProfileOrBannerImages(GeneralResponseModel generalResponseModel, bool fromProfile) {
    try {
      if (generalResponseModel.data['profile_image_full_url']?.toString().isNotEmpty ?? false) {
        if (fromProfile) {
          vendorOrBusinessDetail?.page?.profileImage =
              generalResponseModel.data['profile_image_full_url'];
        }
        addUpProfileImageVendor(generalResponseModel.data['user_id'],
            generalResponseModel.data['profile_image_full_url']);
      }
      if (generalResponseModel.data['banner_image_full_url']?.toString().isNotEmpty ?? false) {
        if (fromProfile) {
          vendorOrBusinessDetail?.page?.bannerImage =
              generalResponseModel.data['banner_image_full_url'];
        }
        addUpBannerImageVendor(generalResponseModel.data['user_id'],
            generalResponseModel.data['banner_image_full_url']);
      }
    } catch (e) {
      log("exception in adding up images => ${e.toString()}");
    }
  }

  ///remove profile or banner images for vendor/business
  ///
  removeProfileOrBannerImages(int userId, int profile, int banner) {
    try {
      if (profile == 1) {
        if (vendorOrBusinessDetail != null) {
          vendorOrBusinessDetail?.page?.profileImage = null;
        }
        removeProfileImageVendor(userId);
      }
      if (banner == 1) {
        if (vendorOrBusinessDetail != null) {
          vendorOrBusinessDetail?.page?.bannerImage = null;
        }
        removeBannerImageVendor(userId);
      }
    } catch (e) {
      log("exception in removing images => ${e.toString()}");
    }
    update();
  }

  /// Product Counter
  productCounterFunction(bool isPlus) {
    if (isPlus) {
      productCounter = productCounter + 1;
    } else {
      if (productCounter.value != 0) {
        productCounter = productCounter - 1;
      }
    }
    update();
  }

  addedSelectedImagesToCreatePostModel(
    List<XFile> files,
  ) {
    localCreateProduct.value.productMedia ??= [];
    files.map((e) {
      localCreateProduct.value.productMedia!
          .add(LocalPostMediaModel(mediaType: MediaTypeEnum.image, mediaFile: File(e.path)));
    }).toList();
    update();
  }

  /// add data to local Create products

  addUpProductDetailToLocal(dynamic value, ProductDetailsEnums productDetailEnums) {
    switch (productDetailEnums) {
      case ProductDetailsEnums.name:
        localCreateProduct.value.productName = value;
        update();
        break;
      case ProductDetailsEnums.categoryName:
        localCreateProduct.value.categoryName = value;
        update();
        break;
      case ProductDetailsEnums.subCategoryName:
        localCreateProduct.value.subCategoryName = value;
        update();
        break;
      case ProductDetailsEnums.categoryId:
        localCreateProduct.value.categoryId = value.toString();
        update();
        break;
      case ProductDetailsEnums.subCategoryId:
        localCreateProduct.value.subCategoryId = value.toString();
        update();
        break;
      case ProductDetailsEnums.price:
        localCreateProduct.value.price = value.replaceAll("\$", " ");
        update();
        break;
      case ProductDetailsEnums.description:
        localCreateProduct.value.description = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $productDetailEnums----->");
        }
    }
  }

  bool createProductValidation() {
    if (localCreateProduct.value.productName != null &&
        localCreateProduct.value.productName!.isNotEmpty &&
        localCreateProduct.value.categoryName != null &&
        localCreateProduct.value.categoryName!.isNotEmpty &&
        categoryController.text.isNotEmpty &&
        subCategoryController.text.isNotEmpty &&
        localCreateProduct.value.price != null &&
        localCreateProduct.value.price.toString().isNotEmpty &&
        ((localCreateProduct.value.productMedia?.isNotEmpty ?? false) ||
            (localCreateProduct.value.previousMedia?.isNotEmpty ?? false))) {
      return true;
    } else {
      return false;
    }
  }

  assignBusinessLocationSearchTempValueToMain() {
    businessSearchModel.value.stateId = businessSearchModel.value.temStateId;
    businessSearchModel.value.cityId = businessSearchModel.value.temCityId;
    businessSearchModel.value.cityName = businessSearchModel.value.temCityName;
    businessSearchModel.value.stateName = businessSearchModel.value.temStateName;
    update();
  }

  bool searchBusinessModelValidation() {
    if (businessSearchModel.value.isUnionShop != null ||
        (businessSearchModel.value.searchKeyWord != null &&
            businessSearchModel.value.searchKeyWord!.isNotEmpty) ||
        businessSearchModel.value.cityId != null ||
        businessSearchModel.value.stateId != null) {
      return true;
    } else {
      return false;
    }
  }

  clearBusinessSearchLocationFilter() {
    businessSearchModel.value.stateId = null;
    businessSearchModel.value.cityId = null;
    businessSearchModel.value.cityName = null;
    businessSearchModel.value.stateName = null;
    businessSearchModel.value.temStateId = null;
    businessSearchModel.value.temCityId = null;
    businessSearchModel.value.temCityName = null;
    businessSearchModel.value.temStateName = null;

    cityList = [];
    update();
  }

  bool containsUSACountryCode(String phoneNumber) {
    // Define a regular expression pattern to match the USA country code "+1"
    RegExp usaCountryCodePattern = RegExp(r"^\+1");

    // Use the hasMatch method to check if the phone number contains the USA country code
    return usaCountryCodePattern.hasMatch(phoneNumber);
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------------DATA ASSIGNMENTS TO EDIT DETAILS--------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///previous data assignment to to update the vendor or business details
  dataAssignmentsToEditVendorOrBusinessDetails() {
    try {
      localAddVendor.value.vendorDetailModel = VendorDetailModel();
      localAddVendor.value.vendorDetailModel?.isUnionShop =
          vendorOrBusinessDetail?.isUnionShop ?? 0;
      localAddVendor.value.vendorDetailModel?.vendorName = vendorOrBusinessDetail?.name;
      localAddVendor.value.vendorDetailModel?.stateId = vendorOrBusinessDetail?.stateId;
      localAddVendor.value.vendorDetailModel?.state = Get.find<AppConfigController>()
          .getStateObjectFromId(vendorOrBusinessDetail?.stateId ?? 0);
      update();
      if (localAddVendor.value.vendorDetailModel?.state != null) {
        cityList = localAddVendor.value.vendorDetailModel?.state?.stateCities ?? [];
        update();
      }

      localAddVendor.value.vendorDetailModel?.city = Get.find<AppConfigController>()
          .getCityObjectFromStateFromId(
              vendorOrBusinessDetail?.stateId ?? 0, vendorOrBusinessDetail?.cityId ?? 0);
      localAddVendor.value.vendorDetailModel?.cityId = vendorOrBusinessDetail?.cityId;
      localAddVendor.value.vendorDetailModel?.servicesTag =
          vendorOrBusinessDetail?.page?.tags?.map((e) => e.name ?? "").toList();
      localAddVendor.value.vendorDetailModel?.about = vendorOrBusinessDetail?.page?.about;
    } catch (e) {
      log("exception in vendor details data assignment => ${e.toString()}");
    }
    update();
  }

  ///data assignment to update the vendor contact info
  dataAssignmentsToEditVendorOrBusinessContactInfo() {
    try {
      localAddVendor.value.vendorContactInfo = PartyContactInfoModel();
      localAddVendor.value.vendorDetailModel = VendorDetailModel();
      localAddVendor.value.vendorDetailModel?.servicesTag =
          vendorOrBusinessDetail?.page?.tags?.map((e) => e.name ?? "").toList();
      localAddVendor.value.vendorContactInfo?.officialWebsite =
          vendorOrBusinessDetail?.page?.websiteLink;
      localAddVendor.value.vendorContactInfo?.fbLink = vendorOrBusinessDetail?.page?.facebookLink;
      localAddVendor.value.vendorContactInfo?.twitterLink =
          vendorOrBusinessDetail?.page?.twitterLink;
      localAddVendor.value.vendorDetailModel?.stateId = vendorOrBusinessDetail?.stateId;
      localAddVendor.value.vendorDetailModel?.cityId = vendorOrBusinessDetail?.cityId;
      localAddVendor.value.vendorContactInfo?.linkedinLink =
          vendorOrBusinessDetail?.page?.linkedInLink;
      localAddVendor.value.vendorContactInfo?.ytLink = vendorOrBusinessDetail?.page?.youtubeLink;
      localAddVendor.value.vendorContactInfo?.emails = vendorOrBusinessDetail?.page?.email;
      localAddVendor.value.vendorContactInfo?.phone = vendorOrBusinessDetail?.page?.phoneNumber;
      localAddVendor.value.vendorContactInfo?.address = vendorOrBusinessDetail?.page?.address;
      localAddVendor.value.vendorContactInfo?.textController =
          TextEditingController(text: vendorOrBusinessDetail?.page?.address ?? "");
      update();
    } catch (e) {
      log("exception in vendor contact info data assignment => ${e.toString()}");
    }
    update();
  }

  dataAssignmentToUpdateProduct(GlobalProductModel product) {
    localCreateProduct.value = LocalAddProduct();
    if (product.subCategory != null && product.subCategory!.isNotEmpty) {
      localCreateProduct.value.categoryId = product.subCategory![0].parentCategory != null
          ? product.subCategory![0].parentCategory?.id.toString()
          : "";
      localCreateProduct.value.categoryName = product.subCategory![0].parentCategory != null
          ? product.subCategory![0].parentCategory?.title
          : "";
      update();
    }
    if (product.subCategory != null && product.subCategory!.isNotEmpty) {
      localCreateProduct.value.subCategoryName = product.subCategory![0].title ?? "";
      localCreateProduct.value.subCategoryId = product.subCategory![0].id.toString();
      update();
    }
    categoryController.text = localCreateProduct.value.categoryName ?? "";
    subCategoryController.text = localCreateProduct.value.subCategoryName ?? "";
    localCreateProduct.value.description = product.description;
    localCreateProduct.value.productName = product.productTitle;
    localCreateProduct.value.price = product.price?.toString();
    localCreateProduct.value.previousMedia = List<Medias>.from(
            (product.medias?.map((e) => e.toJson()).toList() ?? []).map((e) => Medias.fromJson(e)))
        .toList();
    localCreateProduct.value.isTopProduct = product.isTopProduct?.toString();
    localCreateProduct.value.id = product.id;
    update();

    Get.toNamed(routeCreateProduct, arguments: true);
  }

  ///verification document data assignment to edit
  ///verification data
  ///
  dataAssignmentToEditUpdateVerificationDocument(VerificationModel verificationModel) {
    try {
      localVerificationModel.value = verificationModel;
    } catch (e) {
      log(e.toString());
    }
    update();
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------VENDOR STATISTICS ON TAPS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///like button On tap
  ///
  likeButtonOnTap() async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().likeRequest(
        PageTypeEnums.Page.name,
        vendorOrBusinessDetail!.page!.id!,
        Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      vendorOrBusinessDetail?.page?.isLiked = true;
      vendorOrBusinessDetail?.page?.likesCount = vendorOrBusinessDetail?.page?.likesCount + 1;
      update();
      update();
    }
  }

  ///like button On tap
  ///
  unlikeButtonOnTap() async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().unlikeRequest(
        PageTypeEnums.Page.name,
        vendorOrBusinessDetail!.page!.id!,
        Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      vendorOrBusinessDetail?.page?.isLiked = false;
      vendorOrBusinessDetail?.page?.likesCount = vendorOrBusinessDetail?.page?.likesCount - 1;
      update();
    }
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------BUSINESS REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create vendor or business request
  ///
  Future<GeneralResponseModel?> createVendorRequest(AddVendorModel addVendorModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().createVendorRepo(addVendorModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddVendor.value.selectedVendorId = generalResponseModel.data['id'];
        currentVendorId?.value = generalResponseModel.data['id'];
        currentPageId?.value = generalResponseModel.data['page']['id'];
        Util.dismiss();
        updateStep(currentStep.value + 1);
        GlobalVendorModel? globalVendorModel =
            GlobalVendorModel.fromJson(generalResponseModel.data);
        globalVendorModel.page ??= page.Page();
        globalVendorModel.page?.address = addVendorModel.vendorContactInfo?.address;
        myVendors ??= [];
        myVendors!.insert(0, globalVendorModel);
        localAddVendor.value = AddVendorModel();
        cityList = [];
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
      log("exception in creating vendor => ${e.toString()}");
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
      GeneralResponseModel? generalResponseModel = await VendorRepository().getMyVendorsRepo(
          queryParams: ApiHelper.getQueryParamsWithCustomPage(myVendorPagination.currentPage!));
      if (generalResponseModel?.status?.success == true) {
        if (myVendorPagination.currentPage != 1) {
          myVendors?.addAll(List<GlobalVendorModel>.from(
              generalResponseModel?.data.map((e) => GlobalVendorModel.fromJson(e))).toList());
        } else {
          myVendors = List<GlobalVendorModel>.from(
              generalResponseModel?.data.map((e) => GlobalVendorModel.fromJson(e))).toList();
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

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    int? index = timelinePosts!.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelinePosts?[index].currentVisibleMedia = page + 1;
    }
    update();
  }

  ///Business Search
  getBusinessSearchListingRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true) {
        businessSearchPagination.currentPage = businessSearchPagination.currentPage! + 1;
      }
      if (businessSearchModel.value.cityId != null ||
          businessSearchModel.value.stateId != null ||
          businessSearchModel.value.searchKeyWord != null ||
          businessSearchModel.value.isUnionShop != null) {
        GeneralResponseModel? generalResponseModel = await VendorRepository().getMyVendorsRepo(
            queryParams: ApiHelper.getBusinessSearchQueryParam(
          isPublic: 1,
          stateId: businessSearchModel.value.stateId,
          cityId: businessSearchModel.value.cityId,
          isUnionShop: businessSearchModel.value.isUnionShop,
          searchKeyWord: businessSearchModel.value.searchKeyWord,
        ));
        if (generalResponseModel?.status?.success == true) {
          if (businessSearchPagination.currentPage != 1) {
            myBusinessSearch?.addAll(List<GlobalVendorModel>.from(
                generalResponseModel?.data.map((e) => GlobalVendorModel.fromJson(e))).toList());
          } else {
            myBusinessSearch = List<GlobalVendorModel>.from(
                generalResponseModel?.data.map((e) => GlobalVendorModel.fromJson(e))).toList();
          }
          if (generalResponseModel?.globalPaginationModel != null) {
            businessSearchPagination = generalResponseModel!.globalPaginationModel!;
          }
          update();
        } else if (generalResponseModel?.status?.success == false &&
            generalResponseModel?.status?.message != null) {
          Util.showToast(generalResponseModel!.status!.message!);
        } else {
          Util.showToast(AppTexts.errorTryAGainLater);
        }
      } else {
        log("No Data in search model");
      }
    } catch (e) {
      log("exception in get business search => ${e.toString()}");
    }
    myBusinessSearch ??= null;
    update();
  }

  ///get vendor/business detail request
  ///
  getVendorOrBusinessDetailRequest(int id,
      {bool? isPrivate = true, bool? getOtherDetails = true}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().getVendorOrBusinessDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        vendorOrBusinessDetail = GlobalPartyDetailModel.fromJson(generalResponseModel?.data);
        currentVendorId?.value = vendorOrBusinessDetail!.id!;
        currentPageId?.value = vendorOrBusinessDetail!.page!.id!;
        if (getOtherDetails!) {
          getProductListApi(
            businessId: vendorOrBusinessDetail?.page?.user?.id.toString(),
          );
          getBusinessTimelineListing(vendorOrBusinessDetail!.page!.user!.id!, isPrivate: isPrivate);
        }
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

  ///get timeline listing
  ///
  getBusinessTimelineListing(int id, {bool? updatePage = false, isPrivate = false}) async {
    GeneralResponseModel? generalResponseModel = await CommonApiController()
        .getTimelineRequestForAllTypeOfPages(id,
            updatePage: updatePage,
            pageNumber: updatePage! ? ((timelinePagination.currentPage ?? 0) + 1) : 1,
            isPublic: isPrivate == true ? 0 : 1);
    if (generalResponseModel != null) {
      if (generalResponseModel.data != null) {
        if (updatePage) {
          timelinePosts ??= [];
          timelinePosts!.addAll(List<GlobalTimelineModel>.from(
                  generalResponseModel.data.map((element) => GlobalTimelineModel.fromJson(element)))
              .toList());
          if (isPrivate!) {
            timelinePosts ??= [];
            timelinePosts!.addAll(List<GlobalTimelineModel>.from(generalResponseModel.data
                .map((element) => GlobalTimelineModel.fromJson(element))).toList());
          }
        } else {
          timelinePosts = List<GlobalTimelineModel>.from(
                  generalResponseModel.data.map((element) => GlobalTimelineModel.fromJson(element)))
              .toList();
          if (isPrivate!) {
            myTimelineListing ??= [];
            myTimelineListing = List<GlobalTimelineModel>.from(generalResponseModel.data
                .map((element) => GlobalTimelineModel.fromJson(element))).toList();
          }
        }
        if (isPrivate!) {
          myTimelinePagination =
              generalResponseModel.globalPaginationModel ?? GlobalPaginationModel();
        }
        timelinePagination = generalResponseModel.globalPaginationModel ?? GlobalPaginationModel();
      }
      timelinePosts ??= [];
      myTimelineListing ??= [];
      update();
    }
  }

  ///upload vendor profile and banner images
  ///
  Future<GeneralResponseModel?> uploadProfileAndBannerImagesRequest(AddVendorModel addVendorModel,
      {String type = "Business", bool? fromProfile = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .uploadProfileOrBannerImagesRepo(currentVendorId!.value.toString(),
              addVendorModel.profilePhoto, addVendorModel.coverPhoto, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        addUpProfileOrBannerImages(generalResponseModel, fromProfile!);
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
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///update vendor personal info request
  ///
  Future<GeneralResponseModel?> updateVendorPersonalInfoRequest(
      AddVendorModel addVendorModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().updateVendorPersonalInfoRepo(addVendorModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddVendor.value.vendorDetailModel = VendorDetailModel();
        getVendorOrBusinessDetailRequest(currentVendorId!.value);
        update();
        Util.dismiss();
        Get.back();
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

  ///Update vendor or business contact info request
  ///
  Future<GeneralResponseModel?> updateVendorContactInfoRequest(
      AddVendorModel addVendorModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().updateVendorBusinessContactInfoRepo(addVendorModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        localAddVendor.value.vendorContactInfo = PartyContactInfoModel();
        getVendorOrBusinessDetailRequest(currentVendorId!.value);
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
        return null;
      }
      return null;
    } catch (e) {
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
        .addUpdateVerificationDocumentsRepo(verificationModel, isUpdate: isUpdate);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      localVerificationModel.value =
          VerificationModel(documentType: VerificationDocumentsEnums.passport_id.name);
      Util.dismiss();
      getVendorOrBusinessDetailRequest(vendorOrBusinessDetail!.id!, getOtherDetails: false);
      update();
      if (isUpdate == false) {
        Get.toNamed(routeVendorSuccess);
      } else {
        Get.back();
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
  deletedPageRequest(int id, String type) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deletePageRepo(id, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast("${vendorOrBusinessDetail!.page!.displayName!} ${AppTexts.pageDeleted}");
        Util.dismiss();
        Future.delayed(const Duration(seconds: 1), () {
          Get.back();
          Get.back();
        });
        myVendors!.removeWhere((element) => element.id == id);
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

  ///get following vendors/businesses listing
  ///
  getFollowingVendorsListing(int id, {String? type, bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      currentPage = followingVendorPagination.currentPage! + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper().getCustomStatesListingParams(
              action: StatesEnums.Followings.name,
              type: PageTypeEnums.User.name,
              actionType: PageTypeEnums.Business.name,
              id: id,
              page: currentPage,
              perPage: 15));
      update();
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          followingVendors ??= [];
          followingVendors?.addAll(List<UserGlobal>.from(generalResponseModel?.data)
              .map((e) => UserGlobal.fromJson(e))
              .toList());
        } else {
          followingVendors =
              List<UserGlobal>.from(generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
                  .toList();
        }
        followingVendorPagination =
            generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get following vendors => ${e.toString()}");
    }
    followingVendors ??= [];
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------Business REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create New Products
  ///
  Future<GeneralResponseModel?> createNewProductApi() async {
    Util.showLoading(AppTexts.pleaseWait);
    if (localCreateProduct.value.deletedMedia?.isNotEmpty ?? false) {
      await Get.find<CommonApiController>()
          .deleteMediaRequestFunction(localCreateProduct.value.deletedMedia!);
    }
    GeneralResponseModel? generalResponseModel = await VendorRepository().createUpdateProductRepo(
        localCreateProduct.value, vendorOrBusinessDetail?.page?.user?.id.toString() ?? "");
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      globalProductList ??= [];
      GlobalProductModel? productModel = GlobalProductModel.fromJson(generalResponseModel.data);
      if (localCreateProduct.value.id != null) {
        getProductDetailRequest(localCreateProduct.value.id!);
      }
      if (localCreateProduct.value.id == null) {
        if (localCreateProduct.value.isTopProduct == "1") {
          globalTopProductList.insert(0, productModel);
        } else {
          globalProductList!.insert(0, productModel);
        }
      } else {
        globalTopProductList.removeWhere((element) => element.id == productModel.id);
        globalProductList!.removeWhere((element) => element.id == productModel.id);
        if (localCreateProduct.value.isTopProduct == "1") {
          globalTopProductList.insert(0, productModel);
        } else {
          globalProductList!.insert(0, productModel);
        }
      }

      localCreateProduct.value = LocalAddProduct();
      categoryController.clear();
      subCategoryController.clear();
      Util.dismiss();
      Navigator.of(Get.context!).pop();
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

  /// get products
  getProductListApi({
    bool updatePage = false,
    String? businessId,
    String? inActiveProduct,
  }) async {
    try {
      GeneralResponseModel? generalResponseModel = await VendorRepository().getProductListingRepo(
          queryParams: ApiHelper.getProductQueryParam(
        businessId: businessId,
        perPage: 10,
        page: updatePage ? productPagination.currentPage! + 1 : 1,
        sortField: "created_at",
        isPublic:
            vendorOrBusinessDetail!.page!.createdBy == Get.find<UserController>().userModel.value.id
                ? null
                : 1,
        sortOrder: "Desc",
        inActiveProduct: inActiveProduct, //// 0- hidden and 1 -all
      ));
      if (generalResponseModel?.status?.success == true) {
        if (!updatePage) {
          globalProductList = List<GlobalProductModel>.from(
              generalResponseModel?.data.map((e) => GlobalProductModel.fromJson(e))).toList();
          update();
        } else {
          globalProductList ??= [];
          globalProductList?.addAll(List<GlobalProductModel>.from(
              generalResponseModel?.data.map((e) => GlobalProductModel.fromJson(e))).toList());
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          productPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get products => ${e.toString()}");
    }
    update();
  }

  /// get Top-products -------------------> commenting for the time being
  // getTopProductListApi({String? inActiveProduct}) async {
  //   try {
  //     GeneralResponseModel? generalResponseModel = await VendorRepository().getTopProductRepo(
  //         queryParams: ApiHelper.getProductQueryParam(
  //       businessId: vendorOrBusinessDetail?.page?.user?.id.toString() ?? "0",
  //       inActiveProduct: inActiveProduct,
  //       topProducts: 1,
  //       //perPage: 5,
  //       // page: productPagination.currentPage,
  //       // sortField: "created_at",
  //       // isPublic:
  //       //     vendorOrBusinessDetail!.page!.createdBy == Get.find<UserController>().userModel.value.id
  //       //         ? null
  //       //         : 1,
  //     ));
  //     if (generalResponseModel?.status?.success == true) {
  //       globalTopProductList.value = List<GlobalProductModel>.from(
  //           generalResponseModel?.data.map((e) => GlobalProductModel.fromJson(e))).toList();
  //       update();
  //     } else if (generalResponseModel?.status?.success == false &&
  //         generalResponseModel?.status?.message != null) {
  //       Util.showToast(generalResponseModel!.status!.message!);
  //     } else {
  //       Util.showToast(AppTexts.errorTryAGainLater);
  //     }
  //   } catch (e) {
  //     log("exception in get top- products => ${e.toString()}");
  //   }
  //   update();
  // }

  ///Get Product detail
  getProductDetailRequest(int id) async {
    try {
      productDetail = null;

      GeneralResponseModel? generalResponseModel =
          await VendorRepository().getProductDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        productDetail = GlobalProductModel.fromJson(generalResponseModel?.data ?? {});
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        productDetail = GlobalProductModel();
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
      } else {
        productDetail = GlobalProductModel();
        Util.showToast(AppTexts.errorTryAGainLater);
        update();
      }
    } catch (e) {
      log("exception in product detail request => ${e.toString()}");
      productDetail = GlobalProductModel();
      update();
    }
    update();
  }

  /// get category
  getAllCategoryApi() async {
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().getCategoryRepo(CategoryType.product);
      if (generalResponseModel?.status?.success == true) {
        globalCategoryList.value = List<GlobalCategoryModel>.from(
            generalResponseModel?.data.map((e) => GlobalCategoryModel.fromJson(e))).toList();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get product-category => ${e.toString()}");
    }
    update();
  }

  deleteProductRequest(int id, {bool? isTop}) async {
    try {
      Util.showLoading(AppTexts.loading);
      GeneralResponseModel? generalResponseModel = await VendorRepository().deleteProductRepo(id);
      if (generalResponseModel?.status?.success == true) {
        if (isTop == true) {
          globalTopProductList.removeWhere((element) => element.id == id);
        } else {
          globalProductList?.removeWhere((element) => element.id == id);
        }

        Util.dismiss();
        Get.back();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();

      log("exception in delete product  => ${e.toString()}");
    }
    update();
  }

  hideShowProductRequest(String productId, String status) async {
    try {
      Util.showLoading(AppTexts.loading);
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().productHideShowRepo(productId, status);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel?.status?.message ?? "");
        // globalProductList?.removeWhere((element) => element.id == id);
        Util.dismiss();
        Get.back();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();

      log("exception in hide/show product  => ${e.toString()}");
    }
    update();
  }

  ///product Search
  searchFromProducts({
    bool updatePage = false,
  }) async {
    try {
      if (updatePage == true) {
        productSearchPagination.currentPage = productSearchPagination.currentPage! + 1;
      }

      if (checkIfAnyProductSearchSelected() == true) {
        GeneralResponseModel? generalResponseModel = await VendorRepository().getProductListingRepo(
            queryParams: ApiHelper.getProductQueryParam(
          businessId: vendorOrBusinessDetail?.page?.user?.id.toString() ?? "",
          perPage: 10,
          page: productSearchPagination.currentPage,
          sortOrder: "Desc",
          sortField: "created_at",
          isPublic: vendorOrBusinessDetail!.page!.createdBy ==
                  Get.find<UserController>().userModel.value.id
              ? null
              : 1,
          productKeyword: localProductSearch.value.productName,
          maxPrice: localProductSearch.value.maxPrice != null &&
                  localProductSearch.value.maxPrice!.isNotEmpty
              ? int.parse(localProductSearch.value.maxPrice!)
              : null,
          minPrice: localProductSearch.value.minPrice != null &&
                  localProductSearch.value.minPrice!.isNotEmpty
              ? int.parse(localProductSearch.value.minPrice!)
              : null,
          categoryId: localProductSearch.value.categoryId,
          subCategoryId: localProductSearch.value.subCategoryId,
        ));
        if (generalResponseModel?.status?.success == true) {
          if (productSearchPagination.currentPage == 1) {
            globalSearchProductList = List<GlobalProductModel>.from(
                generalResponseModel?.data.map((e) => GlobalProductModel.fromJson(e))).toList();
          } else {
            globalSearchProductList ??= [];
            globalSearchProductList?.addAll(List<GlobalProductModel>.from(
                generalResponseModel?.data.map((e) => GlobalProductModel.fromJson(e))).toList());
          }
          if (generalResponseModel?.globalPaginationModel != null) {
            productSearchPagination = generalResponseModel!.globalPaginationModel!;
          }
          update();
        } else if (generalResponseModel?.status?.success == false &&
            generalResponseModel?.status?.message != null) {
          Util.showToast(generalResponseModel!.status!.message!);
        } else {
          Util.showToast(AppTexts.errorTryAGainLater);
        }
      }
    } catch (e) {
      log("exception in product search => ${e.toString()}");
    }
    update();
  }

  updateIsLoading(bool value) {
    isLoading.value = value;
    update();
  }

  assignTempCategoryValueToMain() {
    localProductSearch.value.categoryId = localProductSearch.value.temCategoryId;
    localProductSearch.value.subCategoryId = localProductSearch.value.temSubCategoryId;
    localProductSearch.value.categoryName = localProductSearch.value.temCategoryName;
    localProductSearch.value.subCategoryName = localProductSearch.value.temSubCategoryName;
    update();
  }

  assignTempPriceToMain() {
    localProductSearch.value.maxPrice = localProductSearch.value.temMaxPrice;
    localProductSearch.value.minPrice = localProductSearch.value.temMinPrice;
    update();
  }

  bool? checkIfAnyProductSearchSelected() {
    if (localProductSearch.value.productName != null ||
        localProductSearch.value.categoryId != null ||
        localProductSearch.value.subCategoryId != null ||
        (localProductSearch.value.maxPrice != null && localProductSearch.value.minPrice != null) ||
        localProductSearch.value.productName != null) {
      return true;
    } else {
      return false;
    }
  }

  /// clear Product search local data
  clearProductSearchLocalData() {
    localProductSearch.value = LocalProductSearchModel();
    globalSearchProductList?.clear();
    productSearchPagination = GlobalPaginationModel();
    myProductSearchController = ScrollController();
    update();
  }

  clearCategory() {
    localProductSearch.value.categoryName = null;
    localProductSearch.value.temCategoryName = null;
    localProductSearch.value.temSubCategoryName = null;
    localProductSearch.value.temSubCategoryId = null;
    localProductSearch.value.temCategoryId = null;
    localProductSearch.value.subCategoryName = null;
    localProductSearch.value.categoryId = null;
    localProductSearch.value.subCategoryId = null;
    globalSearchProductList = null;
    update();
  }

  clearPriceFilter() {
    localProductSearch.value.maxPrice = null;
    localProductSearch.value.temMinPrice = null;
    localProductSearch.value.temMaxPrice = null;
    localProductSearch.value.minPrice = null;
    globalSearchProductList = null;
    update();
  }
}
