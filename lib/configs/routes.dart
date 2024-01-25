import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/dashboard_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/order_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/screens/Report/notification_appeal_details.dart';
import 'package:select_elect/screens/Report/notification_report_detail.dart';
import 'package:select_elect/screens/Report/report_screen.dart';
import 'package:select_elect/screens/Report/report_success.dart';
import 'package:select_elect/screens/Report/reported_blocked_access.dart';
import 'package:select_elect/screens/Report/send_appeal.dart';
import 'package:select_elect/screens/authentication/change_password.dart';
import 'package:select_elect/screens/authentication/forgot_password.dart';
import 'package:select_elect/screens/authentication/login_screen.dart';
import 'package:select_elect/screens/authentication/otp_screen.dart';
import 'package:select_elect/screens/authentication/sign_up.dart';
import 'package:select_elect/screens/bottom_bar/bottom_bar.dart';
import 'package:select_elect/screens/business/add_business/add_new_business.dart';
import 'package:select_elect/screens/business/add_business/business_details.dart';
import 'package:select_elect/screens/business/add_business/contact_info.dart';
import 'package:select_elect/screens/business/add_business/intro_business.dart';
import 'package:select_elect/screens/business/add_business/vendor_form_scucess.dart';
import 'package:select_elect/screens/business/add_business/vendor_verify_document.dart';
import 'package:select_elect/screens/business/business_screen.dart';
import 'package:select_elect/screens/business/business_search/business_search.dart';
import 'package:select_elect/screens/business/cart/inquiry_sent_success.dart';
import 'package:select_elect/screens/business/cart/send_inquiry.dart';
import 'package:select_elect/screens/business/cart/view_cart.dart';
import 'package:select_elect/screens/business/edit_vendor/edit_vendor_profile.dart';
import 'package:select_elect/screens/business/products/create_product.dart';
import 'package:select_elect/screens/business/products/product_detail.dart';
import 'package:select_elect/screens/business/products/product_search/product_search.dart';
import 'package:select_elect/screens/business/products/products_listing.dart';
import 'package:select_elect/screens/business/view_business_profile/vendor_all_stats/vendor_stats.dart';
import 'package:select_elect/screens/business/view_business_profile/view_vendor.dart';
import 'package:select_elect/screens/campaign/add_campaign/add_new_campaign.dart';
import 'package:select_elect/screens/campaign/add_campaign/campaign_created_success.dart';
import 'package:select_elect/screens/campaign/add_campaign/introduce_campaign.dart';
import 'package:select_elect/screens/campaign/view_campaign/view_campaign_screen.dart';
import 'package:select_elect/screens/components/no_internet/no_internet_available.dart';
import 'package:select_elect/screens/discover/discover_event_more.dart';
import 'package:select_elect/screens/discover/discover_more.dart';
import 'package:select_elect/screens/discover/search.dart';
import 'package:select_elect/screens/events/going_events_listing.dart';
import 'package:select_elect/screens/events/invite_followers_to_event.dart';
import 'package:select_elect/screens/events/manage_events/add_event/add_new_event.dart';
import 'package:select_elect/screens/events/manage_events/add_event/event_submit_sccuess.dart';
import 'package:select_elect/screens/events/manage_events/event_screen.dart';
import 'package:select_elect/screens/events/public_explore/explore_event.dart';
import 'package:select_elect/screens/events/public_explore/explore_event_details.dart';
import 'package:select_elect/screens/home/home.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_ballot_compare_result.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_ballot_result.dart';
import 'package:select_elect/screens/home/home_newsfeed/comments_screen.dart';
import 'package:select_elect/screens/home/home_newsfeed/create_post_screen.dart';
import 'package:select_elect/screens/home/home_newsfeed/post_info_screen.dart';
import 'package:select_elect/screens/home/home_newsfeed/share_post_screeen.dart';
import 'package:select_elect/screens/home/home_newsfeed/single_post_screen.dart';
import 'package:select_elect/screens/home/polls/create_poll.dart';
import 'package:select_elect/screens/home_politician_profile/become_volunteer/politician_volunteer.dart';
import 'package:select_elect/screens/home_politician_profile/become_volunteer/volunteer_info.dart';
import 'package:select_elect/screens/home_politician_profile/endorse/politician_endorse.dart';
import 'package:select_elect/screens/home_politician_profile/politician_compare/politician_profile_compare.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/politician_profile.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/politician_profile_states_user.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_volunteer.dart';
import 'package:select_elect/screens/issues/issue_screen.dart';
import 'package:select_elect/screens/issues/view_issue/issue_stats.dart';
import 'package:select_elect/screens/issues/view_issue/view_issue_screen.dart';
import 'package:select_elect/screens/job_board/apply_job.dart';
import 'package:select_elect/screens/job_board/job_board_Home.dart';
import 'package:select_elect/screens/job_board/job_board_search.dart';
import 'package:select_elect/screens/job_board/job_details.dart';
import 'package:select_elect/screens/job_board/manage_job/applicants_info.dart';
import 'package:select_elect/screens/job_board/manage_job/create_job.dart';
import 'package:select_elect/screens/job_board/manage_job/job_post_sccuess.dart';
import 'package:select_elect/screens/job_board/manage_job/manage_job_detail.dart';
import 'package:select_elect/screens/job_board/manage_job/manage_jobboard.dart';
import 'package:select_elect/screens/map/google_map.dart';
import 'package:select_elect/screens/meeting/add_invitees.dart';
import 'package:select_elect/screens/meeting/create_meeting.dart';
import 'package:select_elect/screens/meeting/general_meeting/user_meetings_screen.dart';
import 'package:select_elect/screens/meeting/invitation_sent_successfully.dart';
import 'package:select_elect/screens/meeting/meeting_detail.dart';
import 'package:select_elect/screens/meeting/meeting_screen.dart';
import 'package:select_elect/screens/meeting/send_meeting_minutes.dart';
import 'package:select_elect/screens/notification/notification_screen.dart';
import 'package:select_elect/screens/on_boarding/on_boarding.dart';
import 'package:select_elect/screens/orders/order_details.dart';
import 'package:select_elect/screens/orders/order_listing.dart';
import 'package:select_elect/screens/organization/organization_detail.dart';
import 'package:select_elect/screens/organization/organization_screen.dart';
import 'package:select_elect/screens/party/add_party/add_contact_info.dart';
import 'package:select_elect/screens/party/add_party/add_manifesto.dart';
import 'package:select_elect/screens/party/add_party/add_new_party.dart';
import 'package:select_elect/screens/party/add_party/add_party_details.dart';
import 'package:select_elect/screens/party/add_party/add_party_submit_success.dart';
import 'package:select_elect/screens/party/add_party/introduce_party.dart';
import 'package:select_elect/screens/party/add_party/party_verify_document.dart';
import 'package:select_elect/screens/party/associated_politicians_listing.dart';
import 'package:select_elect/screens/party/edit_party/edit_party.dart';
import 'package:select_elect/screens/party/members/add_member.dart';
import 'package:select_elect/screens/party/members/member_detail.dart';
import 'package:select_elect/screens/party/members/member_invitation.dart';
import 'package:select_elect/screens/party/members/members_listing.dart';
import 'package:select_elect/screens/party/party_screen.dart';
import 'package:select_elect/screens/party/view_party/party_state.dart';
import 'package:select_elect/screens/party/view_party/view_party_screen.dart';
import 'package:select_elect/screens/politicians/add_a_politician/add_politician.dart';
import 'package:select_elect/screens/politicians/add_a_politician/add_request_submitted.dart';
import 'package:select_elect/screens/politicians/add_a_politician/education_details_screen.dart';
import 'package:select_elect/screens/politicians/add_a_politician/introduce_a_candidate.dart';
import 'package:select_elect/screens/politicians/add_a_politician/introduce_a_politician.dart';
import 'package:select_elect/screens/politicians/add_a_politician/political_experience.dart';
import 'package:select_elect/screens/politicians/add_a_politician/politician_name.dart';
import 'package:select_elect/screens/politicians/add_a_politician/politician_official_info.dart';
import 'package:select_elect/screens/politicians/add_a_politician/position_issues.dart';
import 'package:select_elect/screens/politicians/add_a_politician/professional_experience.dart';
import 'package:select_elect/screens/politicians/add_a_politician/volunteer_experience.dart';
import 'package:select_elect/screens/politicians/edit_politician/edit_politician_profile.dart';
import 'package:select_elect/screens/politicians/politicians_screen.dart';
import 'package:select_elect/screens/politicians/verification_documents_screen.dart';
import 'package:select_elect/screens/setting/change_password_screen.dart';
import 'package:select_elect/screens/setting/privacy_policy.dart';
import 'package:select_elect/screens/setting/problem_submitted_successful.dart';
import 'package:select_elect/screens/setting/report_problem.dart';
import 'package:select_elect/screens/setting/setting_screen.dart';
import 'package:select_elect/screens/splash/splash_screen.dart';
import 'package:select_elect/screens/terms_codition/terms_codition.dart';
import 'package:select_elect/screens/user_profile/components/image_post_preview.dart';
import 'package:select_elect/screens/user_profile/components/my_info.dart';
import 'package:select_elect/screens/user_profile/components/video_post_preview.dart';
import 'package:select_elect/screens/user_profile/edit_user_profile/edit_user_about.dart';
import 'package:select_elect/screens/user_profile/edit_user_profile/edit_user_details.dart';
import 'package:select_elect/screens/user_profile/edit_user_profile/edit_user_profile.dart';
import 'package:select_elect/screens/user_profile/user_profile.dart';
import 'package:select_elect/utils/keyboard_dismiss.dart';

import '../screens/components/media_preview/image_preview.dart';

const routeSplash = '/Splash';
const routeOnBoarding = '/onBoarding';
const routeLogin = '/login';
const routeHome = '/routeHome';
const routeOTP = '/routeOTP';
const routeSignUp = '/routeSignUp';
const routeDashboard = '/routeDashboard';
const routeHomeBallotResult = '/routeHomeBallotResult';
const routeHomePoliticianProfile = '/routeHomePoliticianProfile';
const routePoliticianProfileStats = '/routePoliticianProfileStateUser';
const routeHomeBallotCompareResult = '/routeHomeBallotCompareResult';
const routeBecomeVolunteer = '/routeBecomeVolunteer';
const routePostInfo = '/routePostInfo';
const routeCreatePost = '/routeCreatePost';
const routeCommentsScreen = '/routeCommentsScreen';
const routeForgotPassword = '/routeForgotPassword';
const routeChangePassword = '/ChangePassword';
const routeEndorse = '/routeEndorse';
const routeProfileCompare = '/routeProfileCompare';
const routeImagePreview = '/routeImagePreview';
const routesUserProfile = '/routesUserProfile';
const routeMyInfo = '/routeMyInfo';
const routeImagePostPreview = '/routeImagePostPreview';
const routeVideoPostPreview = '/routeVideoPostPreview';
const routeDiscoverMore = '/routeDiscoverMore';
const routeSearch = '/routeSearch';
const routeVolunteerInfo = '/routeVolunteerInfo';
const routeSharePost = '/routeSharePost';
const routeDiscoverEventMore = "/routeDiscoverEventMore";
const routeSinglePostScreen = "/routeSinglePostScreen";

///politician routes
const routePoliticiansScreen = '/routePoliticiansScreen';
const routeIntroducePolitician = '/routeIntroducePolitician';
const routeAddPolitician = '/routeAddPolitician';
const routeAddPoliticianRequestSubmitted = '/routeAddPoliticianRequestSubmitted';
const routeEditPoliticianProfile = '/routeEditPoliticianProfile';
const routePoliticianName = '/routePoliticianName';
const routePoliticianOfficialInfo = '/routePoliticianOfficialInfo';
const routePoliticianExperience = '/routePoliticianExperience';
const routePoliticianProfessionalExperience = '/routePoliticianProfessionalExperience';
const routePoliticianVolunteerExperience = '/routePoliticianVolunteerExperience';
const routePoliticianEducation = '/routePoliticianEducation';
const routePoliticianPositionIssues = '/routePoliticianPositionIssues';
const routeAnnounceCandidacy = '/routeAnnounceCandidacy';
const routeDocumentsVerificationScreen = '/routeDocumentsVerificationScreen';

///party routes
const routeParties = '/routeParties';
const routeIntroParty = '/routeIntroParty';
const routeAddParty = '/routeAddParty';
const routeAddPartySubmit = '/routeAddPartySubmit';
const routeEditPartyProfile = '/routeEditPartyProfile';
const routePartyDetail = '/routePartyDetail';
const routePartyContactInfo = '/routePartyContactInfo';
const routePartyUploadManifesto = '/routePartyUploadManifesto';
const routeViewPartyScreen = '/routeViewPartyScreen';
const routeViewPartyStat = '/routeViewPartyStat';
const routeVerifyPartyDocuments = '/PartyVerifyDocument';
const routeAssociatedPoliticians = '/routeAssociatedPoliticians';

///organization routes
const routeOrganizationDetail = '/routeOrganizationDetail';
const routeOrganizations = '/routeOrganizations';

///Business routes
const routeBusinessScreen = '/routeBusinessScreen';
const routeIntroVendor = '/vendorController';
const routeAddAnVendor = '/routeAddAnVendor';
const routeVendorSuccess = '/routeVendorSuccess';
const routeViewVendor = '/routeViewVendor';
const routeViewVendorStats = '/routeViewVendorStats';
const routeEditVendorProfile = '/routeEditVendorProfile';
const routeVendorDetailForm = '/routeVendorDetailForm';
const routeVendorContactInfo = '/routeVendorContactInfo';
const routeVendorVerificationDocs = '/routeVendorVerificationDocs';
const routeProductDetail = '/routeProductDetail';
const routeBusinessSearch = '/routeBusinessSearch';
const routeCreateProduct = '/routeCreateProduct';
const routeViewCart = '/routeViewCart';
const routeSendInquiry = '/routeSendInquiry';
const routeSendInquirySuccess = '/routeSendInquirySuccess';
const routeOrderListing = '/routeOrderListing';
const routeOrderDetails = '/routeOrderDetails';
const routeProductSearch = '/routeProductSearch';

///issues routes
const routeIssuesScreen = '/routeIssuesScreen';
const routeViewIssue = '/routeViewIssue';
const routeViewIssueStats = '/routeViewIssueStats';

///report routes
const routeReport = '/routeReport';
const routeReportSuccess = '/routeReportSuccess';

///notification routes
const routeNotificationReportDetail = '/routeNotificationReportDetail';
const routeNotificationSendAppeal = '/routeNotificationSendAppeal';
const routeNotificationAppealDetails = '/routeNotificationAppealDetails';
const routeAccountAccessBlock = '/routeAccountAccessBlock';

///general user routes
const routeEditUserProfile = '/routeEditUserProfile';
const routeEditUserAbout = '/routeEditUserAbout';
const routeEditUserDetail = '/routeEditUserDetail';

///terms & condition
const routeTermsCondition = '/routeTermsCondition';
const routeGoogleMap = '/routeGoogleMap';

///Job-Board
const routeProfileJobBoard = '/routeProfileJobBoard';
const routeJobDetail = '/routeJobDetail';
const routeCreateJob = '/routeCreateJob';
const routeApplyJob = '/routeApplyJob';
const routeMangeJobBoard = '/routeMangeJobBoard';
const routePostSuccess = '/routePostSuccess';
const routeManageJobDetails = '/routeManageJobDetails';
const routeApplicantInfo = '/routeApplicantInfo';
const routeJobSearch = '/routeJobSearch';

///Create Polls
const routeCreatePolls = "/routeCreatePolls";

///member
const routeMemberListing = "/routeMemberListing";
const routeAddNewMember = "/routeAddNewMember";
const routeAddNewMemberInvitation = "/routeAddNewMemberInvitation";
const routeMemberDetail = "/routeMemberDetail";

///meeting
const routeMeetingScreen = "/routeMeetingScreen";
const routeCreateMeeting = "/routeCreateMeeting";
const routeAddInvitees = "/routeAddInvitees";
const routeInvitationSentSuccess = "/routeInvitationSentSuccess";
const routeMeetingDetail = "/routeMeetingDetail";
const routeSendMinutesOfMeeting = "/routeSendMinutesOfMeeting";
const routeGeneralMeeting = "/routeGeneralMeeting";

///Event
const routeExploreEvent = "/routeExploreEvent";
const routeExploreEventDetail = "/routeExploreEventDetail";
const routeEventScreen = "/routeEventScreen";
const routeAddNewEvent = "/routeAddNewEvent";
const routeEventAddedSuccess = "/routeEventAddedSuccess";
const routeInviteFollowers = "/routeInviteFollowers";
const routeGoingEventsListing = "/routeGoingEventsListing";

///Campaign
const routeIntroduceCampaign = "/routeIntroduceCampaign";
const routeAddNewCampaign = "/routeAddNewCampaign";
const routeCampaignCreatedSuccess = "/routeCampaignCreatedSuccess";
const routeViewCampaignScreen = "/routeViewCampaignScreen";

///no internet
const routeNoInternet = "/routeNoInternet";

///Drawer-Volunteer
const routeDrawerVolunteer = "/routeDrawerVolunteer";

///setting
const routeSettingScreen = "/routeSettingScreen";
const routePrivacyPolicy = "/routePrivacyPolicy";
const routeChangePasswordScreen = "/routeChangePasswordScreen";
const routeReportAProblem = "/routeReportAProblem";
const routeReportAProblemSuccess = "/routeReportAProblemSuccess";

///notification
const routeNotificationScreen = "/routeNotificationScreen";

///product list
const routerProductList = "/routerProductList";

class Routes {
  static final routes = [
    GetPage(
      name: routeSplash,
      page: () => const TKDismiss(SplashScreen()),
    ),
    GetPage(
        name: routeOnBoarding,
        page: () => const TKDismiss(OnBoarding()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(() => AuthenticationController());
        })),
    GetPage(
        name: routeLogin,
        page: () => TKDismiss(LoginScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(() => AuthenticationController());
        })),
    GetPage(
      name: routeHome,
      page: () => TKDismiss(HomeScreen()),
    ),
    GetPage(
        name: routeOTP,
        page: () => TKDismiss(EnterOTPScreen(
              isLogin: Get.arguments as bool?,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(() => AuthenticationController());
        })),
    GetPage(
        name: routeSignUp,
        page: () => TKDismiss(SignUpScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(() => AuthenticationController());
        })),
    GetPage(
      name: routeHomeBallotResult,
      page: () => const TKDismiss(HomeBallotResult()),
    ),
    GetPage(
        name: routeHomePoliticianProfile,
        page: () => TKDismiss(
              PoliticianProfile(
                index: Get.arguments as int,
              ),
            ),
        binding: BindingsBuilder(() {
          Get.lazyPut<PoliticianController>(
            () => PoliticianController(
              isPrivateView: RxBool(Get.arguments[0]),
            ),
          );
          Get.lazyPut<StatesController>(() => StatesController());
        })),
    GetPage(
      name: routePoliticianProfileStats,
      page: () => TKDismiss(PoliticianProfileStatesUser(
        isPrivateView: Get.arguments[0] as bool,
        title: Get.arguments[1] as String,
      )),
    ),
    GetPage(
      name: routeHomeBallotCompareResult,
      page: () => const TKDismiss(HomeBallotCompareResult()),
    ),
    GetPage(
      name: routeBecomeVolunteer,
      page: () => TKDismiss(PoliticianVolunteer(
        type: Get.arguments as String,
      )),
    ),
    GetPage(
        name: routeDashboard,
        page: () => const TKDismiss(BottomNavBar()),
        binding: BindingsBuilder(() {
          Get.put<DashboardController>(DashboardController());
          Get.lazyPut<MediaPreviewController>(() => MediaPreviewController());
          Get.lazyPut<HomeController>(() => HomeController());
          Get.lazyPut<DiscoverSearchController>(() => DiscoverSearchController());
          Get.lazyPut<NotificationController>(() => NotificationController());
        })),
    GetPage(
        name: routePostInfo,
        page: () => const TKDismiss(
              (PostInfoScreen()),
            ),
        binding: BindingsBuilder(() {
          Get.put(PostStatisticsController());
        })),
    GetPage(
        name: routeCreatePost,
        page: () => const TKDismiss(CreatePostScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<MediaPreviewController>(() => MediaPreviewController());
          Get.lazyPut<HomeController>(() => HomeController());
        })),
    GetPage(
        name: routeForgotPassword,
        page: () => TKDismiss(ForgotPassword()),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(() => AuthenticationController());
        })),
    GetPage(
        name: routeChangePassword,
        page: () => TKDismiss(ChangePassword(
              email: Get.arguments as String?,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<AuthenticationController>(() => AuthenticationController());
        })),
    GetPage(
      name: routeEndorse,
      page: () => const TKDismiss(PoliticianEndorse()),
    ),
    GetPage(
      name: routeProfileCompare,
      page: () => TKDismiss(HomePoliticianProfileCompare()),
    ),
    GetPage(
        name: routeCommentsScreen,
        page: () => TKDismiss(CommentsScreen(
              profileId: Get.arguments as int,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<CommentsController>(() => CommentsController());
        })),
    GetPage(
        name: routesUserProfile,
        page: () => TKDismiss(UserProfile(
              index: Get.arguments as int,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<ProfileViewController>(() => ProfileViewController());
          Get.lazyPut<StatesController>(() => StatesController());
          Get.lazyPut<MediaPreviewController>(() => MediaPreviewController());
          Get.lazyPut<NotificationController>(() => NotificationController());
        })),
    GetPage(
      name: routeImagePreview,
      page: () => const TKDismiss(ImagePreviewScreen()),
    ),
    GetPage(
      name: routeMyInfo,
      page: () => const TKDismiss(MyInfoScreen()),
    ),
    GetPage(
        name: routeImagePostPreview,
        page: () => const TKDismiss(ImagePostPreviewScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<MediaPreviewController>(() => MediaPreviewController());
        })),
    GetPage(
      name: routeVideoPostPreview,
      page: () => const TKDismiss(VideoPostPreviewScreen()),
    ),
    GetPage(
      name: routeDiscoverMore,
      page: () => TKDismiss(DiscoverMore(
        type: Get.arguments['pageType'],
        hideAppBar: Get.arguments['hideAppBar'],
      )),
    ),
    GetPage(
        name: routeSearch,
        page: () => const TKDismiss(SearchScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<DiscoverSearchController>(() => DiscoverSearchController());
        })),
    GetPage(
        name: routePoliticiansScreen,
        page: () => const TKDismiss(PoliticiansScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<PoliticianController>(
              () => PoliticianController(isPrivateView: RxBool(true)));
        })),
    GetPage(
      name: routeIntroducePolitician,
      page: () => const TKDismiss(IntroduceAPoliticianGuidelines()),
    ),
    GetPage(
      name: routeAddPolitician,
      page: () => const TKDismiss(AddPolitician()),
    ),
    GetPage(
      name: routeAddPoliticianRequestSubmitted,
      page: () => const TKDismiss(AddPoliticianRequestSubmitted()),
    ),
    GetPage(
      name: routeEditPoliticianProfile,
      page: () => const TKDismiss(EditPoliticianProfile()),
    ),
    GetPage(
      name: routePoliticianName,
      page: () => TKDismiss(PoliticianName(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeDocumentsVerificationScreen,
      page: () => TKDismiss(VerificationDocumentsScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePoliticianOfficialInfo,
      page: () => TKDismiss(PoliticianOfficialInfo(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeAnnounceCandidacy,
      page: () => TKDismiss(IntroduceCandidate(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePoliticianExperience,
      page: () => TKDismiss(PoliticalExperienceScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePoliticianProfessionalExperience,
      page: () => TKDismiss(ProfessionalExperienceScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePoliticianVolunteerExperience,
      page: () => TKDismiss(VolunteerExperienceScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePoliticianEducation,
      page: () => TKDismiss(EducationDetailsScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePoliticianPositionIssues,
      page: () => const TKDismiss(PositionOnIssues()),
    ),
    GetPage(
        name: routeParties,
        page: () => TKDismiss(PartyScreen(
              isParty: Get.arguments as bool,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<PartyController>(
              () => PartyController(isParty: RxBool(Get.arguments as bool)));
        })),
    GetPage(
        name: routeOrganizations,
        page: () => TKDismiss(OrganizationsScreen(
              isParty: Get.arguments as bool,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<PartyController>(
              () => PartyController(isParty: RxBool(Get.arguments as bool)));
        })),
    GetPage(
      name: routeIntroParty,
      page: () => TKDismiss(IntroduceParty(
        isParty: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeAddParty,
      page: () => TKDismiss(AddNewParty(
        isParty: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeAddPartySubmit,
      page: () => const TKDismiss(AddPartySubmitSuccess()),
    ),
    GetPage(
      name: routeEditPartyProfile,
      page: () => const TKDismiss(EditPartyDetail()),
    ),
    GetPage(
      name: routePartyDetail,
      page: () => TKDismiss(AddPartyDetailScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePartyContactInfo,
      page: () => TKDismiss(AddContactInfoScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routePartyUploadManifesto,
      page: () => TKDismiss(AddPartyManifesto(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
        name: routeViewPartyScreen,
        page: () => TKDismiss(ViewPartyScreen(
              isPrivateView: Get.arguments as bool,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<StatesController>(() => StatesController());
        })),
    GetPage(
      name: routeVerifyPartyDocuments,
      page: () => TKDismiss(PartyVerifyDocument(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeAssociatedPoliticians,
      page: () => const TKDismiss(AssociatedPoliticiansListing()),
    ),
    GetPage(
      name: routeViewPartyStat,
      page: () => TKDismiss(
        PartyStates(
          isPrivateView: Get.arguments as bool,
        ),
      ),
    ),
    GetPage(
      name: routeOrganizationDetail,
      page: () => TKDismiss(OrganizationDetailPage(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
        name: routeBusinessScreen,
        page: () => const TKDismiss(BusinessScreen()),
        binding: BindingsBuilder(() {
          Get.lazyPut<VendorController>(() => VendorController());
        })),
    GetPage(
      name: routeIntroVendor,
      page: () => const TKDismiss(IntroduceBusiness()),
    ),
    GetPage(
      name: routeAddAnVendor,
      page: () => const TKDismiss(AddNewVendor()),
    ),
    GetPage(
      name: routeVendorSuccess,
      page: () => const TKDismiss(AddVendorSubmitSuccess()),
    ),
    GetPage(
      name: routeViewVendorStats,
      page: () => const TKDismiss(VendorStatTab()),
    ),
    GetPage(
      name: routeEditVendorProfile,
      page: () => const TKDismiss(EditVendorProfile()),
    ),
    GetPage(
      name: routeVendorDetailForm,
      page: () => TKDismiss(BusinessDetails(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeVendorContactInfo,
      page: () => TKDismiss(AddVendorContactInfoScreen(
        showAppBar: Get.arguments as bool,
      )),
    ),
    GetPage(
        name: routeViewVendor,
        page: () => TKDismiss(ViewVendorScreen(
              isPrivateView: Get.arguments as bool,
            )),
        binding: BindingsBuilder(() {
          Get.lazyPut<StatesController>(() => StatesController());
        })),
    GetPage(
      name: routeVendorVerificationDocs,
      page: () => TKDismiss(VendorVerifyDocument(
        showAppBar: Get.arguments as bool,
      )),
    ),

    ///product detail route
    GetPage(
      name: routeProductDetail,
      page: () => TKDismiss(ProductDetailsScreen(
        fromProfile: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeIssuesScreen,
      page: () => const TKDismiss(IssueScreen()),
    ),
    GetPage(
      name: routeViewIssue,
      page: () => TKDismiss(ViewIssueScreen(
        index: Get.arguments as int,
      )),
    ),
    GetPage(
      name: routeViewIssueStats,
      page: () => const TKDismiss(IssueStats()),
    ),
    GetPage(
      name: routeReport,
      page: () => const TKDismiss(ReportScreen()),
    ),
    GetPage(
      name: routeReportSuccess,
      page: () => const TKDismiss(ReportSuccess()),
    ),
    GetPage(
      name: routeNotificationReportDetail,
      page: () => const TKDismiss(NotificationReportDetail()),
    ),
    GetPage(
      name: routeNotificationSendAppeal,
      page: () => const TKDismiss(NotificationSendAppeal()),
    ),
    GetPage(
      name: routeNotificationAppealDetails,
      page: () => const TKDismiss(NotificationAppealDetails()),
    ),
    GetPage(
      name: routeAccountAccessBlock,
      page: () => const TKDismiss(AccountBlocked()),
    ),
    GetPage(
      name: routeEditUserProfile,
      page: () => TKDismiss(EditUserProfile(index: Get.arguments as int)),
    ),
    GetPage(
      name: routeEditUserAbout,
      page: () => const TKDismiss(EditUserAbout()),
    ),
    GetPage(
      name: routeEditUserDetail,
      page: () => const TKDismiss(EditUserDetail()),
    ),
    GetPage(
      name: routeVolunteerInfo,
      page: () => TKDismiss(VolunteerInfo(
        isUser: Get.arguments[0] as bool,
        status: Get.arguments[1],
      )),
    ),
    GetPage(
      name: routeTermsCondition,
      page: () => const TKDismiss(TermsConditions()),
    ),
    GetPage(
      name: routeGoogleMap,
      page: () => const TKDismiss(GoogleMapScreen()),
    ),
    GetPage(
        name: routeProfileJobBoard,
        page: () => const TKDismiss(JobBoardHome()),
        binding: BindingsBuilder(() {
          Get.lazyPut<JobBoardController>(() => JobBoardController(
                isPrivate: false.obs,
              ));
          Get.find<JobBoardController>();
        })),
    GetPage(
      name: routeJobDetail,
      page: () => const TKDismiss(JobDetails()),
    ),
    GetPage(
      name: routeCreateJob,
      page: () => const TKDismiss(CreateJob()),
    ),
    GetPage(
      name: routeApplyJob,
      page: () => const TKDismiss(ApplyForJob()),
    ),
    GetPage(
        name: routeMangeJobBoard,
        page: () => const TKDismiss(ManageJobBoard()),
        binding: BindingsBuilder(() {
          Get.put(JobBoardController(
            isPrivate: true.obs,
          )).onInit();
        })),
    GetPage(
      name: routePostSuccess,
      page: () => const TKDismiss(JobPostSuccess()),
    ),
    GetPage(
      name: routeManageJobDetails,
      page: () => const TKDismiss(ManageJobDetails()),
    ),
    GetPage(
      name: routeApplicantInfo,
      page: () => const TKDismiss(ApplicantInfo()),
    ),
    GetPage(
      name: routeJobSearch,
      page: () => TKDismiss(JobBoardSearch(
        fromPrivate: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeBusinessSearch,
      page: () => const TKDismiss(BusinessSearch()),
    ),
    GetPage(
      name: routeCreateProduct,
      page: () => TKDismiss(CreateNewProduct(
        fromEdit: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeCreatePolls,
      page: () => const TKDismiss(CreatePoll()),
    ),
    GetPage(
      name: routeViewCart,
      page: () => const TKDismiss(ViewCart()),
    ),
    GetPage(
      name: routeSendInquiry,
      page: () => TKDismiss(SendInquiry()),
    ),
    GetPage(
      name: routeSendInquirySuccess,
      page: () => const TKDismiss(InquirySentSuccessfully()),
    ),
    GetPage(
        name: routeOrderListing,
        page: () => TKDismiss(OrderListing(
              fromBusinessDrawer: Get.arguments as bool,
            )),
        binding: BindingsBuilder(() {
          Get.put(OrderController(isPrivate: RxBool(Get.arguments as bool)));
        })),
    GetPage(
      name: routeOrderDetails,
      page: () => TKDismiss(OrderDetails(
        fromBusinessDrawer: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeProductSearch,
      page: () => const TKDismiss(ProductsSearch()),
    ),
    GetPage(
        name: routeMemberListing,
        page: () => const TKDismiss(
              MembersListing(),
            ),
        binding: BindingsBuilder(() {
          Get.put(MemberController(isPrivate: true.obs));
        })),
    GetPage(
      name: routeAddNewMember,
      page: () => TKDismiss(AddNewMember()),
    ),
    GetPage(
      name: routeAddNewMemberInvitation,
      page: () => const TKDismiss(MemberInvitationFromNotification()),
    ),
    GetPage(
      name: routeMemberDetail,
      page: () => const TKDismiss(MemberDetail()),
    ),
    GetPage(
        name: routeMeetingScreen,
        page: () => TKDismiss(MeetingScreen(
              isPrivate: Get.arguments as bool,
            )),
        binding: BindingsBuilder(() {
          Get.put(MeetingController(true.obs));
        })),
    GetPage(
      name: routeCreateMeeting,
      page: () => const TKDismiss(CreateMeeting()),
    ),
    GetPage(
        name: routeAddInvitees,
        page: () => const TKDismiss(AddInvites()),
        binding: BindingsBuilder(() {
          Get.put(MemberController(isPrivate: true.obs));
        })),
    GetPage(
      name: routeInvitationSentSuccess,
      page: () => const TKDismiss(InvitationSentSuccessfully()),
    ),
    GetPage(
      name: routeMeetingDetail,
      page: () => const TKDismiss(MeetingDetailScreen()),
    ),
    GetPage(
      name: routeSendMinutesOfMeeting,
      page: () => const TKDismiss(SendMeetingMinutes()),
    ),
    GetPage(
        name: routeExploreEvent,
        page: () => TKDismiss(ExploreEvents(
              index: Get.arguments as int,
            )),
        binding: BindingsBuilder(() {
          Get.put(EventController());
        })),
    GetPage(
      name: routeExploreEventDetail,
      page: () => TKDismiss(ExploreEventDetails(
        index: Get.arguments as int,
      )),
    ),
    GetPage(
        name: routeEventScreen,
        page: () => TKDismiss(EventScreen(
              index: Get.arguments as int,
            )),
        binding: BindingsBuilder(() {
          Get.put(EventController());
        })),
    GetPage(
      name: routeAddNewEvent,
      page: () => const TKDismiss(AddNewEvent()),
    ),
    GetPage(
      name: routeGoingEventsListing,
      page: () => const TKDismiss(GoingEventsListing()),
    ),
    GetPage(
      name: routeEventAddedSuccess,
      page: () => const TKDismiss(EventAddedSuccess()),
    ),
    GetPage(
      name: routeInviteFollowers,
      page: () => const TKDismiss(InviteFollowersToEvent()),
    ),
    GetPage(
        name: routeIntroduceCampaign,
        page: () => const TKDismiss(IntroduceCampaign()),
        binding: BindingsBuilder(() {
          Get.put(CampaignController());
        })),
    GetPage(
      name: routeAddNewCampaign,
      page: () => const TKDismiss(AddNewCampaign()),
    ),
    GetPage(
      name: routeCampaignCreatedSuccess,
      page: () => const TKDismiss(CampaignCreatedSuccess()),
    ),
    GetPage(
      name: routeViewCampaignScreen,
      page: () => TKDismiss(ViewCampaignScreen(
        isPrivateView: Get.arguments as bool,
      )),
    ),
    GetPage(
      name: routeNoInternet,
      page: () => const TKDismiss(NoInternetAvailable()),
    ),
    GetPage(
      name: routeSharePost,
      page: () => const TKDismiss(SharePostScreen()),
    ),
    GetPage(
      name: routeDrawerVolunteer,
      page: () => TKDismiss(ProfileStateVolunteer(isFromDrawer: Get.arguments as bool)),
    ),
    GetPage(
        name: routeGeneralMeeting,
        page: () => const TKDismiss(UserMeetingsScreen()),
        binding: BindingsBuilder(() {
          Get.put(MeetingController(false.obs));
        })),
    GetPage(
      name: routeSettingScreen,
      page: () => const TKDismiss(SettingScreen()),
    ),
    GetPage(
      name: routePrivacyPolicy,
      page: () => const TKDismiss(PrivacyPolicyScreen()),
    ),
    GetPage(
        name: routeChangePasswordScreen,
        page: () => TKDismiss(ChangePasswordScreen()),
        binding: BindingsBuilder(() {
          Get.put(AuthenticationController());
        })),
    GetPage(
      name: routeDiscoverEventMore,
      page: () => const TKDismiss(DiscoverEventMore()),
    ),
    GetPage(
      name: routeReportAProblem,
      page: () => const TKDismiss(ReportAProblem()),
    ),
    GetPage(
      name: routeReportAProblemSuccess,
      page: () => const TKDismiss(ProblemSubmittedSuccess()),
    ),
    GetPage(
      name: routeNotificationScreen,
      page: () => const TKDismiss(NotificationScreen()),
    ),
    GetPage(
      name: routerProductList,
      page: () => const TKDismiss(ProductsListing(
        fromProfile: true,
        fromRoute: true,
      )),
    ),
    GetPage(
      name: routeSinglePostScreen,
      page: () => TKDismiss(SinglePostScreen(
        profileId: Get.arguments as int,
      )),
    ),
  ];
}

/// Tap Keyboard dismiss
///
class TKDismiss extends StatelessWidget {
  const TKDismiss(this.child, {Key? key}) : super(key: key);
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return KeyboardDismissOnTap(child: child);
  }
}
