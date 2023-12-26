import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class EndorsementsDataController extends GetxController implements GetxService {
  ///followers Listing On tap
  ///
  politicianEndorsementsOnTap(Page page, {bool? isPrivateView = false}) {
    Get.put(StatesController());
    if (isPrivateView!) {
      Get.find<HomeController>().tabController.animateTo(1);
    }

    Get.find<StatesController>()
        .updatePageStatesTotalCount(page, PageTypeEnums.Politician);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followings.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivateView, page.displayName ?? ""],
    );
  }

  ///politician's endorsed count on tap
  ///
  politicianEndorsedOnTap(Page page, {isPrivateView = false}) {
    Get.find<HomeController>().tabController.animateTo(2);
    Get.put(StatesController());
    Get.find<StatesController>()
        .updatePageStatesTotalCount(page, PageTypeEnums.Politician);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    if (isPrivateView) {
      Get.find<StatesController>().getStatesListing(page.id!,
          action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
      Get.find<StatesController>().getStatesListing(page.id!,
          action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);
      Get.find<StatesController>().getStatesListing(page.id!,
          action: StatesEnums.Volunteers.name, type: PageTypeEnums.User.name);
    } else {
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);
    }
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivateView, page.displayName ?? ""],
    );
  }

  ///party's endorsements count On tap
  ///
  partyEndorsementsCountOnTap(Page page, {bool? isPrivateView = true}) {
    Get.find<PartyController>().isParty.isTrue
        ? Get.find<PartyController>().tabController?.animateTo(1)
        : null;
    Get.put(StatesController());
    Get.find<StatesController>()
        .updatePageStatesTotalCount(page, PageTypeEnums.Political_Party);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    if (Get.find<PartyController>().isParty.isTrue) {
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);
    }
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.Page.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: isPrivateView,
    );
  }

  ///party's or organization's endorsed count on tap
  ///
  partyOrganizationEndorsedCountOnTap(Page page, {bool? v, isPrivate = false}) {
    Get.find<PartyController>().isParty.isTrue
        ? Get.find<PartyController>().tabController?.animateTo(2)
        : Get.find<PartyController>().tabController?.animateTo(1);
    Get.put(StatesController());
    Get.find<StatesController>()
        .updatePageStatesTotalCount(page, PageTypeEnums.Political_Party);
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Endorsed.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    if (Get.find<PartyController>().isParty.isTrue) {
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);
    }

    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.Page.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: isPrivate,
    );
  }

  ///user's endorsed count on tap
  ///
  userEndorsedCountOnTap(UserGlobal userGlobal) {
    Get.find<UserController>().timelineInfoTabController.animateTo(2);
    Get.put(StatesController());
    Get.find<StatesController>()
        .updateUserStatesTotalCount(userGlobal, PageTypeEnums.User);
    Get.find<StatesController>().statisticsData.last.userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    );
  }
}
