// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:io';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/local_data_controllers/post_synchronization_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/find_your_ballot/candidate.dart';
import 'package:select_elect/model/global/find_your_ballot/find_your_ballot.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/page.dart' as page;
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';
import 'package:select_elect/model/local/comment_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/model/local/local_compare_filters_model.dart';
import 'package:select_elect/model/local/local_poll_option.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/repositories/home_repository.dart';
import 'package:select_elect/repositories/politician_repository.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/home/component/table_row.dart';
import 'package:select_elect/statisticsReflectionFunctions/share_post_reflection_functions/share_post_reflection_functions.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';
import 'package:super_tooltip/super_tooltip.dart';

class HomeController extends GetxController
    with GetTickerProviderStateMixin
    implements GetxService {
  late TabController tabController;
  late TabController postInfoTabController;
  ScrollController? scrollController = ScrollController();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = GlobalKey();
  final GlobalKey<FormState> pollFormKey = GlobalKey();
  TextEditingController addressSearchController = TextEditingController();
  RxBool isProfileScroll = false.obs;
  RxBool isClose = false.obs;
  RxInt ballotResultSelectIndex = 0.obs;
  RxBool showCompare = false.obs;
  RxList<Candidates> compareList = <Candidates>[].obs;
  RxList<GlobalPoliticianModel> compareResult = <GlobalPoliticianModel>[].obs;
  List<GlobalPoliticianModel>? comparePoliticiansListing;
  ScrollController comparePoliticiansScrollController = ScrollController();
  GlobalPaginationModel comparePoliticiansPagination = GlobalPaginationModel();
  RxInt currentPage = 0.obs;
  RxInt postInfoCurrentTab = 0.obs;
  Rx<CreatePostModel> createPostModel = CreatePostModel().obs;
  Rx<UserLocalModel> userLocaleModel = UserLocalModel().obs;
  RxString findYourBallotAddress = "".obs;
  String? findYourBallotYear;
  RxBool isCompareSearchOpen = false.obs;
  final pageController = PageController(
    initialPage: 0,
  );

  LocalCompareFiltersModel localCompareFilters = LocalCompareFiltersModel();

  RxBool isSeeMore = false.obs;
  RxBool isSocialOpen = true.obs;
  RxBool comparePoliticianDetailCo = true.obs;
  RxBool positionOnIssueCo = false.obs;
  RxBool politicalExperienceCo = false.obs;
  RxBool volunteerWorkCo = false.obs;
  RxBool educationCo = false.obs;
  RxBool isPositionOPen = false.obs;
  RxString selectType1 = "".obs;
  RxString selectType2 = "".obs;
  RxString selectedEndorseType = "Me".obs;
  RxString selectedEndorseGroup = "".obs;
  RxList<String> selectedVolunteerType = <String>[].obs;
  RxString filterState = "".obs;
  RxInt selectedEndorseIndex = 0.obs;

  ///home global variables // global mean which hold values that we are getting from backend/server
  List<FindYourBallot>? findYourBallotListing;
  GlobalPaginationModel newsFeedPagination = GlobalPaginationModel();
  ScrollController newsFeedScrollController = ScrollController();
  RefreshController newsFeedRefreshController = RefreshController();
  List<GlobalTimelineModel>? newsFeedListing;

  ///ToolTip
  final toolTipController = SuperTooltipController();

  ///poll variable
  DateTime pollCalenderPicker = DateTime.now();
  TextEditingController pollExpireDate = TextEditingController();
  TextEditingController pollExpireTime = TextEditingController();
  List<LocalPollOption> pollList = [];

  /// Home Drawer -
  RxBool isShowDrawerImage = true.obs;
  RxBool isMeetingOpen = true.obs;
  RxBool isPoliticianOpen = true.obs;
  RxBool isPartyOpen = true.obs;
  RxBool isOrgOpen = true.obs;
  RxBool isBusinessOpen = true.obs;

  ///Share a post
  RxBool isSharedPostOpen = false.obs;

  @override
  Future<void> onInit() async {
    tabController = TabController(length: 4, vsync: this);
    postInfoTabController = TabController(length: 2, vsync: this);
    getNewsFeedListingRequest();
    addListenerToNewsFeedScrolling();
    addListenerToComparePoliticiansScrolling();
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
    addPollOptionInitially();
    update();
    super.onInit();
  }

  ///show, hide marker icon
  ///
  showHideMarkerIcon() {
    if (addressSearchController.text.isEmpty) {
      return true;
    } else {
      return false;
    }
  }

  ///
  /// close reorder issue popup
  ///
  closeHomePopUp(bool value) {
    isClose.value = value;
    update();
  }

  updateBallotResultSelectedIndex(int value) {
    ballotResultSelectIndex.value = value;
    update();
  }

  updateCompareList(Candidates candidate) {
    if (compareList.contains(candidate)) {
      compareList.remove(candidate);
      update();
    } else {
      if (compareList.length < 2) {
        compareList.add(candidate);
      }
    }
    if (compareList.isEmpty) {
      showCompare.value = false;
    }
    update();
  }

  updateCompareListFromPoliticians(Candidates candidate) {
    if (compareList
        .where((politician) => politician.politicianDetail?.id == candidate.politicianDetail?.id)
        .toList()
        .isNotEmpty) {
      compareList
          .removeWhere((element) => element.politicianDetail?.id == candidate.politicianDetail?.id);
      update();
    } else {
      if (compareList.length < 2) {
        compareList.add(candidate);
      }
    }
    if (compareList.isEmpty) {
      showCompare.value = false;
    }
    update();
  }

  updateIsOpen(bool value, int index) {
    resultList[index].isOpen = value;
    update();
  }

  updateShowCompare(bool value) {
    showCompare.value = value;
    update();
  }

  updatePoliticianAboutSeeMore(bool value) {
    Get.find<PoliticianController>().politicianDetailList.last.isSeeMoreAbout = value;
    update();
  }

  updatePoliticianFirstCompareSeeMore(
    bool value,
  ) {
    compareResult.first.isReadMore = value;
    update();
  }

  ///create/update post button on tap
  ///
  createUpdatePostButtonOnTap() {
    if (createPostModel.value.id != null) {
      if ((createPostModel.value.postMedia?.isNotEmpty ?? false) ||
          (createPostModel.value.postText?.isNotEmpty ?? false)) {
        updatePostFunction(createPostModel.value,
            createPostModel.value.timelineTypeEnum ?? TimelineTypeEnums.UserTimeline, null);
      } else {
        Util.showToast("Post caption and media both cannot be empty");
      }
    } else {
      if ((createPostModel.value.postText?.isEmpty ?? true) &&
          (createPostModel.value.postMedia?.isEmpty ?? true)) {
        Util.showToast("Post caption and media both cannot be empty");
      } else {
        createPostRequest(createPostModel.value);
      }
    }
  }

  ///share as setter function
  ///
  shareAsDataSetter(page.Page page) {
    createPostModel.value.postAs = page;
    createPostModel.value.typeId = page.user!.id!;
    update();
    if (page.pageableType == PageTypeEnums.Politician.name) {
      createPostModel.value.pageType = PageTypeEnums.Politician;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.PoliticianTimeline;
    } else if (page.pageableType == PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
      createPostModel.value.pageType = PageTypeEnums.Political_Party;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.PartyTimeline;
    } else if (page.pageableType == PageTypeEnums.Business.name) {
      createPostModel.value.pageType = PageTypeEnums.Business;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.BusinessTimeline;
    } else if (page.pageableType == PageTypeEnums.Organization.name) {
      createPostModel.value.pageType = PageTypeEnums.Organization;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.PartyTimeline;
    } else if (page.pageableType == PageTypeEnums.User.name) {
      createPostModel.value.pageType = PageTypeEnums.User;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.PoliticianTimeline;
    } else if (page.pageableType == PageTypeEnums.Event.name) {
      createPostModel.value.pageType = PageTypeEnums.Event;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.EventTimeline;
    } else if (page.pageableType == PageTypeEnums.Issue.name) {
      createPostModel.value.pageType = PageTypeEnums.Issue;
      createPostModel.value.timelineTypeEnum = TimelineTypeEnums.IssueTimeline;
    }
  }

  ///dataAssignmentToShareAPost
  ///
  sharePostDataAssignment(GlobalTimelineModel? timelineModel, TimelineTypeEnums timelineTypeEnum) {
    createPostModel.value = CreatePostModel();
    createPostModel.value.parentPost = timelineModel;
    createPostModel.value.showCreatedBy = true;
    createPostModel.value.typeId = Get.find<UserController>().userModel.value.id;
    createPostModel.value.parentPostTimeline = timelineTypeEnum;
    createPostModel.value.timelineTypeEnum = TimelineTypeEnums.UserTimeline;
    createPostModel.value.pageType = PageTypeEnums.User;
    update();
  }

  updatePoliticianLastCompareSeeMore(
    bool value,
  ) {
    compareResult.last.isReadMore = value;
    update();
  }

  updatePositionOnIssueSeeMoreLess(bool value, int index) {
    Get.find<PoliticianController>()
        .politicianDetailList
        .last
        .politicianDetailModel
        .page!
        .issues![index]
        .description
        ?.readMore = value;
    update();
  }

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    int? index = newsFeedListing!.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      newsFeedListing?[index].currentVisibleMedia = page + 1;
    }
    update();
  }

  ///adding scrolling listener to news feed listing
  ///listing scroll controller
  ///
  addListenerToNewsFeedScrolling() {
    newsFeedScrollController.addListener(() {
      if (newsFeedScrollController.position.maxScrollExtent ==
          newsFeedScrollController.position.pixels) {
        if (newsFeedPagination.currentPage! < newsFeedPagination.lastPage!) {
          getNewsFeedListingRequest(updatePage: true);
        }
      }
    });
  }

  ///adding scrolling listener to compare politicians
  ///listing scroll controller
  ///
  addListenerToComparePoliticiansScrolling() {
    comparePoliticiansScrollController.addListener(() {
      if (comparePoliticiansScrollController.position.maxScrollExtent ==
          comparePoliticiansScrollController.position.pixels) {
        if (comparePoliticiansPagination.currentPage! < comparePoliticiansPagination.lastPage!) {
          getPoliticiansToCompare(localCompareFilters, updatePage: true);
        }
      }
    });
  }

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = newsFeedListing!.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      newsFeedListing?[index].isExpanded = true;
    }
    update();
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = newsFeedListing!.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      newsFeedListing?[index].isExpanded = false;
    }
    update();
  }

  ///on post info tab change function
  ///
  onPostInfoTabChange(int page) {
    postInfoCurrentTab.value = page;
    update();
  }

  ///change post privacy
  ///
  changePostPrivacyFunction(PostPrivacyEnum value) {
    createPostModel.value.postPrivacy = value;
    update();
  }

  ///update user locale model
  ///
  updateUserLocaleModel(UserLocalModel userModel) {
    userLocaleModel.value = userModel;
    update();
  }

  addedSelectedImagesToPostModel(
    List<XFile> files,
  ) {
    createPostModel.value.postMedia ??= [];
    files.map((e) {
      createPostModel.value.postMedia!
          .add(LocalPostMediaModel(mediaType: MediaTypeEnum.image, mediaFile: File(e.path)));
    }).toList();
    update();
  }

  updateProfileScroll(bool va) {
    isProfileScroll.value = va;
    update();
  }

  updateSelectedType1(String value) {
    selectType1.value = value;
    update();
  }

  updateSelectedType2(String value) {
    selectType2.value = value;
    update();
  }

  updateSelectEndorsingType(String value) {
    selectedEndorseType.value = value;
    update();
  }

  updateSelectEndorsingTypeGroup(String value) {
    selectedEndorseGroup.value = value;
    update();
  }

  updateStatInfoTab(int index) {
    tabController.index = index;
    update();
  }

  updateEndorseSelectedIndex(int index) {
    selectedEndorseIndex.value = index;
    update();
  }

  reorderItem(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
      update();
    }

    final String item = accordionHeading.removeAt(oldIndex);
    accordionHeading.insert(newIndex, item);
    update();
  }

  /// Map data to update the post
  ///
  dataAssignmentToUpdatePost(GlobalTimelineModel post, TimelineTypeEnums timelineTypeEnum) {
    createPostModel.value.id = post.id;
    createPostModel.value.previousMedia = post.postMedia;
    if (post.issueId != null) {
      createPostModel.value.globalIssueModel =
          Get.find<IssuesController>().getIssueObjectFromIssueId(post.issueId!);
      createPostModel.value.pageType = PageTypeEnums.Issue;
    }
    createPostModel.value.postPrivacy = post.status == PostPrivacyEnum.public.name
        ? PostPrivacyEnum.public
        : post.status == PostPrivacyEnum.followers.name
            ? PostPrivacyEnum.followers
            : PostPrivacyEnum.private;

    createPostModel.value.postText = post.description;
    createPostModel.value.typeId = post.userId;
    createPostModel.value.timelineTypeEnum = timelineTypeEnum;
    update();
    Get.toNamed(routeCreatePost);
  }

  ///function to return item count for post mdeia
  ///
  returnItemCountForPostMedia() {
    if ((createPostModel.value.postMedia?.length ?? 0) +
            (createPostModel.value.previousMedia?.length ?? 0) <
        4) {
      return ((createPostModel.value.postMedia?.length ?? 0) +
          (createPostModel.value.previousMedia?.length ?? 0) +
          1);
    } else {
      return ((createPostModel.value.postMedia?.length ?? 0) +
          (createPostModel.value.previousMedia?.length ?? 0));
    }
  }

  ///function to display image from new media or old media list
  ///
  functionToDisplayMediaFromPreviousListOrCurrentMediaList(int index) {
    if ((createPostModel.value.previousMedia?.length ?? 0) > index) {
      return true;
    } else {
      return false;
    }
  }

  ////news feed states on taps
  ///

  ///like button On tap
  ///
  Future<GeneralResponseModel?> likeAPost(int postId) async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().likeRequest(
        PageTypeEnums.Post.name, postId, Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      int? index = newsFeedListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        newsFeedListing?[index].likesCount = (newsFeedListing?[index].likesCount ?? 0) + 1;
        newsFeedListing?[index].isLiked = true;
      }
      update();
      likePostReflectionForAllTypeOfTimelines(postId);
      return generalResponse;
    }
    return null;
  }

  ///un like button On tap
  ///
  Future<GeneralResponseModel?> unlikeAPost(int postId) async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().unlikeRequest(
        PageTypeEnums.Post.name, postId, Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      int? index = newsFeedListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        newsFeedListing?[index].likesCount = (newsFeedListing?[index].likesCount ?? 0) - 1;
        newsFeedListing?[index].isLiked = false;
      }
      update();
      unlikePostReflectionForAllTypeOfTimelines(postId);
      return generalResponse;
    }
    return null;
  }

  ///like post reflection for all type of timelines
  ///
  likePostReflectionForAllTypeOfTimelines(int postId) {
    likePostEffectForPoliticianTimeline(postId);
    likePostEffectForPartyOrgaTimeline(postId);
    likePostEffectForBusinessTimeline(postId);
    likePostEffectForUserTimeline(postId);
    likePostEffectForSearch(postId);
    likePostEffectOnPostDetails(postId);
  }

  ///unlike post reflection for all type of timelines
  ///
  unlikePostReflectionForAllTypeOfTimelines(int postId) {
    unlikePostEffectForPoliticianTimeline(postId);
    unlikePostEffectForPartyOrgaTimeline(postId);
    unlikePostEffectForBusinessTimeline(postId);
    unlikePostEffectForUserTimeline(postId);
    unlikePostEffectForSearch(postId);
    unlikePostEffectOnPostDetails(postId);
  }

  ///like post effect for party and organization timeline
  ///
  likePostEffectForPartyOrgaTimeline(int postId) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? index = partyController.timelineListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        partyController.timelineListing?[index].likesCount =
            (partyController.timelineListing?[index].likesCount ?? 0) + 1;
        partyController.timelineListing?[index].isLiked = true;
      }
      partyController.update();
    }
  }

  ///like post effect for business timeline
  ///
  likePostEffectForBusinessTimeline(int postId) {
    if (Get.isRegistered<VendorController>()) {
      VendorController businessController = Get.find<VendorController>();
      try {
        int? index =
            businessController.timelinePosts?.indexWhere((element) => element.id == postId);
        if (index != null && index != -1) {
          businessController.timelinePosts?[index].likesCount =
              (businessController.timelinePosts?[index].likesCount ?? 0) + 1;
          businessController.timelinePosts?[index].isLiked = true;
        }
      } catch (e) {
        log("exception in liking a business post${e.toString()}");
      }
      businessController.update();
    }
  }

  ///un like post effect for party and organization timeline
  ///
  unlikePostEffectForPartyOrgaTimeline(int postId) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? index = partyController.timelineListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        partyController.timelineListing?[index].likesCount =
            (partyController.timelineListing?[index].likesCount ?? 0) - 1;
        partyController.timelineListing?[index].isLiked = false;
      }
      partyController.update();
    }
  }

  ///un like post effect for business timeline
  ///
  unlikePostEffectForBusinessTimeline(int postId) {
    if (Get.isRegistered<VendorController>()) {
      try {
        VendorController businessController = Get.find<VendorController>();
        int? index =
            businessController.timelinePosts?.indexWhere((element) => element.id == postId);
        if (index != null && index != -1) {
          businessController.timelinePosts?[index].likesCount =
              (businessController.timelinePosts?[index].likesCount ?? 0) - 1;
          businessController.timelinePosts?[index].isLiked = false;
        }
        businessController.update();
      } catch (e) {
        log("exception in unliking a business post${e.toString()}");
      }
    }
  }

  ///like post effect for party and organization timeline
  ///
  likePostEffectForUserTimeline(int postId) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      int? index = profileViewController.userProfileDetailsList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount =
            (profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount ??
                    0) +
                1;
        profileViewController.userProfileDetailsList.last.timelineListing?[index].isLiked = true;
      }
      profileViewController.update();
    }
  }

  ///like post effect on post details screen
  ///
  likePostEffectOnPostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      int? index =
          mediaPreviewController.postDetailsListing.indexWhere((element) => element.id == postId);
      if (index != -1) {
        mediaPreviewController.postDetailsListing[index].likesCount =
            (mediaPreviewController.postDetailsListing[index].likesCount ?? 0) + 1;
        mediaPreviewController.postDetailsListing[index].isLiked = true;
      }
      mediaPreviewController.update();
    }
  }

  ///like post effect on post details screen
  ///
  unlikePostEffectOnPostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      int? index =
          mediaPreviewController.postDetailsListing.indexWhere((element) => element.id == postId);
      if (index != -1) {
        mediaPreviewController.postDetailsListing[index].likesCount =
            (mediaPreviewController.postDetailsListing[index].likesCount ?? 0) - 1;
        mediaPreviewController.postDetailsListing[index].isLiked = false;
      }
      mediaPreviewController.update();
    }
  }

  ///like post effect for post search
  ///
  likePostEffectForSearch(int postId) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverController = Get.find<DiscoverSearchController>();
      int? index = discoverController.discoverSearchModel?.searchedPosts
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        discoverController.discoverSearchModel?.searchedPosts?[index].likesCount =
            (discoverController.discoverSearchModel?.searchedPosts?[index].likesCount ?? 0) + 1;
        discoverController.discoverSearchModel?.searchedPosts?[index].isLiked = true;
      }
      discoverController.update();
    }
  }

  ///like post effect for post search
  ///
  unlikePostEffectForSearch(int postId) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverController = Get.find<DiscoverSearchController>();
      int? index = discoverController.discoverSearchModel?.searchedPosts
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        discoverController.discoverSearchModel?.searchedPosts?[index].likesCount =
            (discoverController.discoverSearchModel?.searchedPosts?[index].likesCount ?? 0) - 1;
        discoverController.discoverSearchModel?.searchedPosts?[index].isLiked = false;
      }
      discoverController.update();
    }
  }

  ///un like post effect for user's timeline
  ///
  unlikePostEffectForUserTimeline(int postId) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      int? index = profileViewController.userProfileDetailsList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount =
            (profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount ??
                    0) -
                1;
        profileViewController.userProfileDetailsList.last.timelineListing?[index].isLiked = false;
      }
      profileViewController.update();
    }
  }

  ///like post effect for politician's tmeline
  ///
  likePostEffectForPoliticianTimeline(int postId) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      int? index = politicianController.politicianDetailList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        politicianController.politicianDetailList.last.timelineListing?[index].likesCount =
            (politicianController.politicianDetailList.last.timelineListing?[index].likesCount ??
                    0) +
                1;
        politicianController.politicianDetailList.last.timelineListing?[index].isLiked = true;
      }
      politicianController.update();
    }
  }

  ///un like post effect for politicians timeline
  ///
  unlikePostEffectForPoliticianTimeline(int postId) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      int? index = politicianController.politicianDetailList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        politicianController.politicianDetailList.last.timelineListing?[index].likesCount =
            (politicianController.politicianDetailList.last.timelineListing?[index].likesCount ??
                    0) -
                1;
        politicianController.politicianDetailList.last.timelineListing?[index].isLiked = false;
      }
      politicianController.update();
    }
  }

  ///add comment  on tap
  ///
  Future<GeneralResponseModel?> addCommentOnTap(CommentModel commentModel,
      {bool? fromNewsFeed = true}) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().addCommentRequest(commentModel);
    if (generalResponse?.status?.success == true) {
      Get.find<CommentsController>().commentEffectOnTimelines(commentModel.postId!);
      resetLocalCommentModel();
      update();
      return generalResponse;
    } else {
      return null;
    }
  }

  ///reset local comment model
  ///
  resetLocalCommentModel() {
    CommentsController comController = Get.find<CommentsController>();
    comController.commentsHistoryListing.last.commentLocaleModel.value.parentId = null;
    comController.commentsHistoryListing.last.commentLocaleModel.value.id = null;
    comController.commentsHistoryListing.last.commentLocaleModel.value.text = null;
    comController.commentsHistoryListing.last.commentLocaleModel.value.commentImage = null;
    comController.commentsHistoryListing.last.commentLocaleModel.value.isLongPress = null;
    comController.commentsHistoryListing.last.commentLocaleModel.value.isReply = null;
    comController.commentsHistoryListing.last.commentLocaleModel.value.replyingTo = null;
    comController.update();
  }

  ///get current position if any
  ///
  PoliticalExperienceModel? getCurrentPosition(List<PoliticalExperienceModel> experiences) {
    PoliticalExperienceModel politicalExperienceModel = PoliticalExperienceModel();
    if (experiences.isNotEmpty) {
      politicalExperienceModel = experiences.first;
      for (PoliticalExperienceModel experienceModel in experiences) {
        if (int.parse(experienceModel.endYear ?? DateTime.now().year.toString()) >
            (int.parse(politicalExperienceModel.endYear ?? DateTime.now().year.toString()))) {
          politicalExperienceModel = experienceModel;
        }
      }
    }
    if (int.parse(politicalExperienceModel.endYear ?? (DateTime.now().year - 1).toString()) >=
            DateTime.now().year &&
        politicalExperienceModel.wasElected == true) {
      return politicalExperienceModel;
    } else {
      return null;
    }
  }

  ///political experiences comparing listing
  ///
  List<TableRow> politicalExperiences() {
    List<TableRow> politicalExperienceRows = [];
    for (int i = 0;
        i <
            ((compareResult.first.politicalExperiences?.length ?? 0) >
                    (compareResult.last.politicalExperiences?.length ?? 0)
                ? (compareResult.first.politicalExperiences?.length ?? 0)
                : (compareResult.last.politicalExperiences?.length ?? 0));
        i++) {
      politicalExperienceRows.add(TableRow(children: [
        (compareResult.first.politicalExperiences?.length ?? 0) > i
            ? TableRowTile(
                showBadge: compareResult.first.politicalExperiences![i].wasElected ?? false,
                badgeText: compareResult.first.politicalExperiences![i].wasElected == true
                    ? 'Success'
                    : null,
                value: compareResult.first.politicalExperiences?[i].position != null
                    ? (compareResult.first.politicalExperiences?[i].position?.positionName ??
                        AppTexts.notAvailable)
                    : AppTexts.notAvailable,
                heading:
                    compareResult.first.politicalExperiences?[i].endYear ?? AppTexts.notAvailable)
            : const TableRowTile(showBadge: false, value: "", heading: AppTexts.notAvailable),
        (compareResult.last.politicalExperiences?.length ?? 0) > i
            ? TableRowTile(
                showBadge: compareResult.last.politicalExperiences![i].wasElected ?? false,
                badgeColor: compareResult.last.politicalExperiences![i].wasElected == false
                    ? AppColors.stateWarning500
                    : null,
                badgeText: compareResult.last.politicalExperiences![i].wasElected == true
                    ? "Success"
                    : null,
                value: compareResult.last.politicalExperiences?[i].position != null
                    ? (compareResult.last.politicalExperiences?[i].position?.positionName ??
                        AppTexts.notAvailable)
                    : AppTexts.notAvailable,
                heading:
                    compareResult.last.politicalExperiences?[i].endYear ?? AppTexts.notAvailable)
            : const TableRowTile(value: "", heading: AppTexts.notAvailable),
      ]));
    }
    return politicalExperienceRows;
  }

  ///position on issues compare listing
  ///
  List<TableRow> positionOnIssuesRecords() {
    List<TableRow> positionOnIssuesRecords = [];
    for (int i = 0;
        i <
            ((compareResult.first.page?.issues?.length ?? 0) >
                    (compareResult.last.page?.issues?.length ?? 0)
                ? (compareResult.first.page?.issues?.length ?? 0)
                : (compareResult.last.page?.issues?.length ?? 0));
        i++) {
      positionOnIssuesRecords.add(TableRow(children: [
        (compareResult.first.page?.issues?.length ?? 0) > i
            ? TableRowTile(
                valueWidget: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GeneralExpandableText(
                      max: 0.5,
                      text: compareResult.first.page?.issues?[i].description?.description ?? "",
                      collapseTextName: " ${AppTexts.readLess}",
                      expandTextName: " ${AppTexts.readMore}",
                    ),
                  ],
                ),
                heading: compareResult.first.page?.issues?[i].title ?? AppTexts.notAvailable)
            : const TableRowTile(showBadge: false, value: "", heading: AppTexts.notAvailable),
        (compareResult.last.page?.issues?.length ?? 0) > i
            ? TableRowTile(
                valueWidget: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GeneralExpandableText(
                      max: 0.5,
                      isExpanded: compareResult.last.page?.issues?[i].description?.readMore,
                      text: compareResult.last.page?.issues?[i].description?.description ?? "",
                      collapseTextName: " ${AppTexts.readLess}",
                      expandTextName: " ${AppTexts.readMore}",
                      onTap: () {
                        compareResult.last.page?.issues?[i].description?.readMore = true;
                        update();
                      },
                      lessOnTap: () {
                        compareResult.last.page?.issues?[i].description?.readMore = false;
                        update();
                      },
                    ),
                  ],
                ),
                heading: compareResult.last.page?.issues?[i].title ?? AppTexts.notAvailable)
            : const TableRowTile(value: "", heading: AppTexts.notAvailable),
      ]));
    }
    return positionOnIssuesRecords;
  }

  ///professional experiences comparing listing
  ///
  List<TableRow> professionalExperiences() {
    List<TableRow> professionalExperienceRows = [];
    for (int i = 0;
        i <
            ((compareResult.first.professionalExperiences?.length ?? 0) >
                    (compareResult.last.professionalExperiences?.length ?? 0)
                ? (compareResult.first.professionalExperiences?.length ?? 0)
                : (compareResult.last.professionalExperiences?.length ?? 0));
        i++) {
      professionalExperienceRows.add(
        TableRow(children: [
          (compareResult.first.professionalExperiences?.length ?? 0) > i
              ? TableRowTile(
                  valueWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${compareResult.first.professionalExperiences?[i].jobTitle ?? ""} – ${compareResult.first.professionalExperiences?[i].company ?? ""}",
                        style: AppTextStyle.bodySmallBold,
                      ),
                      GeneralExpandableText(
                        max: 0.5,
                        text: compareResult.first.professionalExperiences?[i].roleDescription ?? "",
                        collapseTextName: " ${AppTexts.readLess}",
                        expandTextName: " ${AppTexts.readMore}",
                      ),
                    ],
                  ),
                  heading:
                      "${compareResult.first.professionalExperiences?[i].startYear} - ${compareResult.first.professionalExperiences?[i].endYear}",
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  ))
              : TableRowTile(
                  valueWidget: Column(
                    children: [
                      Text(
                        "",
                        style: AppTextStyle.bodySmallBold,
                      ),
                    ],
                  ),
                  heading: AppTexts.notAvailable,
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  )),
          (compareResult.last.professionalExperiences?.length ?? 0) > i
              ? TableRowTile(
                  valueWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${compareResult.last.professionalExperiences?[i].jobTitle ?? ""} – ${compareResult.last.professionalExperiences?[i].company ?? ""}",
                        style: AppTextStyle.bodySmallBold,
                      ),
                      GeneralExpandableText(
                        max: 0.5,
                        text: compareResult.last.professionalExperiences?[i].roleDescription ?? "",
                        collapseTextName: " ${AppTexts.readLess}",
                        expandTextName: " ${AppTexts.readMore}",
                      ),
                    ],
                  ),
                  heading:
                      "${compareResult.last.professionalExperiences?[i].startYear} - ${compareResult.last.professionalExperiences?[i].endYear}",
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  ))
              : TableRowTile(
                  valueWidget: Column(
                    children: [
                      Text(
                        "",
                        style: AppTextStyle.bodySmallBold,
                      )
                    ],
                  ),
                  heading: AppTexts.notAvailable,
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
        ]),
      );
    }
    return professionalExperienceRows;
  }

  ///professional experiences comparing listing
  ///
  List<TableRow> volunteerExperiences() {
    List<TableRow> volunteerExperienceRows = [];
    for (int i = 0;
        i <
            ((compareResult.first.volunteerWorks?.length ?? 0) >
                    (compareResult.last.volunteerWorks?.length ?? 0)
                ? (compareResult.first.volunteerWorks?.length ?? 0)
                : (compareResult.last.volunteerWorks?.length ?? 0));
        i++) {
      volunteerExperienceRows.add(
        TableRow(children: [
          (compareResult.first.volunteerWorks?.length ?? 0) > i
              ? TableRowTile(
                  valueWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${compareResult.first.volunteerWorks?[i].volunteerTitle ?? ""}${compareResult.first.volunteerWorks![i].volunteerTitle != null && compareResult.first.volunteerWorks![i].volunteerTitle!.isNotEmpty && compareResult.first.volunteerWorks?[i].organization != null ? " - " : ""}${compareResult.first.volunteerWorks?[i].organization ?? ""}",
                        style: AppTextStyle.bodySmallBold,
                      ),
                      GeneralExpandableText(
                        max: 0.5,
                        text: compareResult.first.volunteerWorks?[i].roleDescription ?? "",
                        collapseTextName: " ${AppTexts.readLess}",
                        expandTextName: " ${AppTexts.readMore}",
                      ),
                    ],
                  ),
                  heading:
                      "${compareResult.first.volunteerWorks?[i].startYear} - ${compareResult.first.volunteerWorks?[i].endYear}",
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  ))
              : TableRowTile(
                  valueWidget: Column(
                    children: [
                      Text(
                        "",
                        style: AppTextStyle.bodySmallBold,
                      ),
                    ],
                  ),
                  heading: AppTexts.notAvailable,
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  )),
          (compareResult.last.volunteerWorks?.length ?? 0) > i
              ? TableRowTile(
                  valueWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${compareResult.last.volunteerWorks?[i].volunteerTitle ?? ""}${compareResult.last.volunteerWorks![i].volunteerTitle != null && compareResult.last.volunteerWorks![i].volunteerTitle!.isNotEmpty && compareResult.last.volunteerWorks![i].organization != null ? " - " : ""}${compareResult.last.volunteerWorks?[i].organization ?? ""}",
                        style: AppTextStyle.bodySmallBold,
                      ),
                      GeneralExpandableText(
                        max: 0.5,
                        text: compareResult.last.volunteerWorks?[i].roleDescription ?? "",
                        collapseTextName: " ${AppTexts.readLess}",
                        expandTextName: " ${AppTexts.readMore}",
                      ),
                    ],
                  ),
                  heading:
                      "${compareResult.last.volunteerWorks?[i].startYear} - ${compareResult.last.volunteerWorks?[i].endYear}",
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  ))
              : TableRowTile(
                  valueWidget: Column(
                    children: [
                      Text(
                        "",
                        style: AppTextStyle.bodySmallBold,
                      )
                    ],
                  ),
                  heading: AppTexts.notAvailable,
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
        ]),
      );
    }
    return volunteerExperienceRows;
  }

  Future<void> openCalender(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2300),
        builder: (context, Widget? child) => Theme(
              data: calenderThemeData,
              child: child!,
            ));

    if (picked != null && picked != pollCalenderPicker) {
      pollCalenderPicker = picked;
      var parse = DateTime.parse(pollCalenderPicker.toString());

      pollExpireDate.text = formatDate(parse, [
        dd,
        ' ',
        M,
        ',',
        ' ',
        yyyy,
      ]);
      createPostModel.value.pollExpirationDate = pollExpireDate.text;
      createPostModel.value.pollExpirationDate = functionToFormatTheDate(parse.toString(), [
        yyyy,
        '-',
        mm,
        '-',
        dd,
      ]);
      pollCalenderPicker = DateTime.now();
      update();
    }
  }

  Future<void> openTimePicker(BuildContext context) async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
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
    if (time != null) {
      pollExpireTime.text = time.format(context);
      createPostModel.value.pollExpirationTime = functionToFormatTheTime(time, context, null);
      update();
    }
  }

  void addNewPollOption() {
    if (pollList.isNotEmpty && pollList.length != 5) {
      pollList.add(LocalPollOption(
        hintText: "Option ${pollList.length + 1}",
        textEditingController: TextEditingController(),
      ));
      update();
    } else {
      Util.showToast("Only 5 option allowed");
    }
  }

  void addPollOptionInitially() {
    pollList = [];
    for (int i = 0; i < 2; i++) {
      pollList.add(LocalPollOption(
        hintText: "Option ${i + 1}",
        textEditingController: TextEditingController(),
      ));
      update();
    }
  }

  void deletePollOption(int index) {
    if (pollList.isNotEmpty && pollList.length > 2) {
      pollList.removeAt(index);
      for (int i = 0; i < pollList.length; i++) {
        pollList[i].hintText = "Option ${i + 1}";
      }
      update();
    }
  }

  findVotedAnswerId(List<PoleAnswers> pollAnswer) {
    for (var answer in pollAnswer) {
      if (answer.isVoted == 1) {
        return answer.id;
      }
    }
    return 0;
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------HOME REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///get parties listing added by me
  ///
  getFindYourBallotRequest(String address, String year, {bool? updatePage = false}) async {
    try {
      Util.showLoading(AppTexts.searchingForCandidates);
      GeneralResponseModel? generalResponseModel =
          await HomeRepository().findYourBallotGetRepo(address, year);
      if (generalResponseModel?.status?.success == true) {
        findYourBallotListing = List<FindYourBallot>.from(
            generalResponseModel?.data.map((e) => FindYourBallot.fromJson(e))).toList();
        if (findYourBallotListing?.isNotEmpty ?? false) {
          findYourBallotListing?.first.isOpened = true;
          update();
          Get.toNamed(routeHomeBallotResult);
        } else {
          Util.dismiss();
          Util.showErrorSnackBar(AppTexts.noCandidatesFound);
        }
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in find your ballot request => ${e.toString()}");
    }
    Util.dismiss();
    findYourBallotListing ??= [];
    update();
  }

  ///function to compare two candidates
  ///
  compareTwoCandidates(List<int> ids) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await HomeRepository().compareRepoFunction(ids);
      if (generalResponseModel?.status?.success == true) {
        compareResult.value = List<GlobalPoliticianModel>.from(
            generalResponseModel?.data.map((e) => GlobalPoliticianModel.fromJson(e))).toList();
        Util.dismiss();
        if (compareResult.isNotEmpty) {
          Get.toNamed(routeHomeBallotCompareResult);
        } else {
          Util.showToast("No comparing data found");
        }
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in compare request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  ///function to create post from a page's timeline, or user's timeline
  ///
  createPostRequest(CreatePostModel postModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      if (postModel.isPoll == true) {
        postModel.pollAnswers = [];
        for (int i = 0; i < pollList.length; i++) {
          postModel.pollAnswers?.add(pollList[i].textEditingController!.text);
        }
      }

      GeneralResponseModel? generalResponseModel =
          await HomeRepository().createPostRequest(postModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        newsFeedListing ??= [];
        newsFeedListing!.insert(0, GlobalTimelineModel.fromJson(generalResponseModel.data));
        pollList = [];
        pollExpireDate.clear();
        pollExpireTime.clear();
        pollList.add(
            LocalPollOption(hintText: "Option 1", textEditingController: TextEditingController()));
        pollList.add(
            LocalPollOption(hintText: "Option 2", textEditingController: TextEditingController()));
        addPostToPagesOrUserTimeline(
            postModel, GlobalTimelineModel.fromJson(generalResponseModel.data));
        pollExpireDate.clear();
        pollExpireTime.clear();
        Util.dismiss();
        Get.back();
        createPostModel.value = CreatePostModel();
        pollCalenderPicker = DateTime.now();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in create post request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  ///function to share a post
  ///
  sharePostRequest(CreatePostModel postModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await HomeRepository().sharePostRepoFunction(postModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        newsFeedListing ??= [];
        newsFeedListing!.insert(0, GlobalTimelineModel.fromJson(generalResponseModel.data));
        addPostToPagesOrUserTimeline(
            postModel, GlobalTimelineModel.fromJson(generalResponseModel.data));
        SharePostReflectionFunction()
            .sharePostReflectionForAllTypeOfTimelines(postModel.parentPost!.id!);
        Util.dismiss();
        Get.back();
        createPostModel.value = CreatePostModel();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in share post request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  ///add created post to news feed and creator's timeline
  ///
  addPostToPagesOrUserTimeline(CreatePostModel postModel, GlobalTimelineModel globalTimelineModel) {
    if (postModel.pageType == PageTypeEnums.Politician &&
        Get.isRegistered<PoliticianController>()) {
      Get.find<PoliticianController>().politicianDetailList.last.timelineListing ??= [];
      Get.find<PoliticianController>()
          .politicianDetailList
          .last
          .timelineListing
          ?.insert(0, globalTimelineModel);
      Get.find<PoliticianController>().update();

      ///adding post to politician details
    } else if ((postModel.pageType == PageTypeEnums.Political_Party ||
            postModel.pageType == PageTypeEnums.Organization) &&
        Get.isRegistered<PartyController>()) {
      Get.find<PartyController>().timelineListing ??= [];
      Get.find<PartyController>().timelineListing?.insert(0, globalTimelineModel);
      Get.find<PartyController>().myTimelineListing?.insert(0, globalTimelineModel);
      Get.find<PartyController>().update();

      ///adding post to politician details
    } else if (postModel.pageType == PageTypeEnums.Business &&
        Get.isRegistered<VendorController>()) {
      Get.find<VendorController>().timelinePosts ??= [];
      Get.find<VendorController>().timelinePosts?.insert(0, globalTimelineModel);
      Get.find<VendorController>().myTimelineListing?.insert(0, globalTimelineModel);
      Get.find<VendorController>().update();

      ///adding post to politician details
    } else if (postModel.pageType == PageTypeEnums.User &&
        Get.isRegistered<ProfileViewController>()) {
      ///adding post to user details
      if (Get.isRegistered<ProfileViewController>() &&
          Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
        Get.find<ProfileViewController>().userProfileDetailsList.last.timelineListing ??= [];
        Get.find<ProfileViewController>()
            .userProfileDetailsList
            .last
            .timelineListing!
            .insert(0, globalTimelineModel);
        Get.find<ProfileViewController>().userProfileDetailsList.last.mediaListing ??= [];
        if (globalTimelineModel.postMedia != null) {
          Get.find<ProfileViewController>()
              .userProfileDetailsList
              .last
              .mediaListing!
              .addAll(globalTimelineModel.postMedia as Iterable<Medias>);
        }
        Get.find<ProfileViewController>().update();
      }
    } else if (postModel.pageType == PageTypeEnums.Event && Get.isRegistered<EventController>()) {
      ///adding post to event timeline
      if (Get.isRegistered<EventController>() &&
          Get.find<EventController>().eventsDetails.isNotEmpty) {
        EventController eventController = Get.find<EventController>();
        eventController.eventsDetails.last.eventTimeline ??= [];
        eventController.eventsDetails.last.eventTimeline!.insert(0, globalTimelineModel);
        eventController.update();
      }
    } else if (postModel.pageType == PageTypeEnums.Issue && Get.isRegistered<IssuesController>()) {
      ///adding post to event timeline
      if (Get.find<IssuesController>().issueDetailsList.isNotEmpty) {
        IssuesController issuesController = Get.find<IssuesController>();
        issuesController.issueDetailsList.last.issueTimeline ??= [];
        issuesController.issueDetailsList.last.issueTimeline!.insert(0, globalTimelineModel);
        issuesController.update();
      }
    }
  }

  ///function to get news feed listing for home page
  ///
  getNewsFeedListingRequest({bool? updatePage = false}) async {
    try {
      GeneralResponseModel? generalResponseModel = await HomeRepository()
          .getNewsFeedListing(page: updatePage! ? newsFeedPagination.currentPage! + 1 : 1);
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          newsFeedListing ??= [];
          newsFeedListing!.addAll(List<GlobalTimelineModel>.from(
              generalResponseModel?.data.map((e) => GlobalTimelineModel.fromJson(e))).toList());
        } else {
          newsFeedListing = List<GlobalTimelineModel>.from(
              generalResponseModel?.data.map((e) => GlobalTimelineModel.fromJson(e))).toList();
        }
        newsFeedPagination = generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in news feed listing request => ${e.toString()}");
    }
    Util.dismiss();
    newsFeedListing ??= [];
    update();
  }

  ///function to update the post
  ///

  updatePostFunction(CreatePostModel postModel, TimelineTypeEnums timelineTypeEnum,
      String? newPrivacyLevel) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      if (postModel.deletedMedia?.isNotEmpty ?? false) {
        await Get.find<CommonApiController>().deleteMediaRequestFunction(postModel.deletedMedia!);
      }
      GeneralResponseModel? generalResponseModel =
          await HomeRepository().updatePostRepoFunction(postModel);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        newsFeedListing ??= [];
        Get.find<PostSynchronizationController>().postUpdateChangeEffect(
            postModel, timelineTypeEnum, newPrivacyLevel, generalResponseModel.data);
        Util.dismiss();
        Get.back();
        createPostModel.value = CreatePostModel();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in update post request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  checkPollOptionValidation() {
    if (pollList.length < 2) {
      Util.showToast("Add at least two options for poll");
    } else {
      for (int i = 0; i < pollList.length; i++) {
        if (pollList[i].textEditingController != null &&
            pollList[i].textEditingController!.text.isEmpty) {
          Util.showToast("Please add poll option value or delete the option without value");
          return false;
        }
      }
    }

    return true;
  }

  clearPollDataWhileGoingBack() {
    pollExpireDate.clear();
    pollExpireTime.clear();
    pollCalenderPicker = DateTime.now();
    createPostModel.value = CreatePostModel();
    pollList = [];
    pollList
        .add(LocalPollOption(hintText: "Option 1", textEditingController: TextEditingController()));
    pollList
        .add(LocalPollOption(hintText: "Option 2", textEditingController: TextEditingController()));
    update();
  }

  ///get politicians listing to compare
  ///
  getPoliticiansToCompare(LocalCompareFiltersModel filters, {bool updatePage = false}) async {
    try {
      if (updatePage == true &&
          comparePoliticiansPagination.currentPage! < comparePoliticiansPagination.lastPage!) {
        comparePoliticiansPagination.currentPage = comparePoliticiansPagination.currentPage! + 1;
      } else {
        comparePoliticiansPagination = GlobalPaginationModel();
      }
      GeneralResponseModel? generalResponseModel = await PoliticianRepository().getPoliticiansRepo(
          queryParams: ApiHelper.getQueryParamsWithCustomPage(
        comparePoliticiansPagination.currentPage!,
        perPage: 10,
        politicianFilters: filters,
      ));
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          comparePoliticiansListing ??= [];
          comparePoliticiansListing!.addAll(List<GlobalPoliticianModel>.from(
              generalResponseModel?.data.map((e) => GlobalPoliticianModel.fromJson(e))).toList());
        } else {
          comparePoliticiansListing = List<GlobalPoliticianModel>.from(
              generalResponseModel?.data.map((e) => GlobalPoliticianModel.fromJson(e))).toList();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          comparePoliticiansPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get compare politicians listing=> ${e.toString()}");
    }
    comparePoliticiansListing ??= [];
    update();
  }
}
