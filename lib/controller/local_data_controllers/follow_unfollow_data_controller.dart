import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class FollowUnFollowDataController extends GetxController
    implements GetxService {
  ///Follow on tap
  ///
  /// on tap function of follow button
  ///

  ///politicians followers count On tap
  ///
  politicianFollowersCountOnTap(Page page, {bool? isPrivate = false}) {
    Get.find<HomeController>().tabController.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsements.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivate, page.displayName ?? ""],
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///party of organization's followers count On tap
  ///
  partyOrganizationFollowersCountOnTap(Page page, {isPrivate = false}) {
    Get.find<PartyController>().tabController?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///
  ///business(vendor) followers count On tap
  ///
  businessFollowersCountOnTap(Page page, {bool? isPrivate = false}) {
    Get.find<VendorController>().tabController?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.toNamed(
      routeViewVendorStats,
      arguments: isPrivate,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///user followings count on tap
  ///
  userFollowingsCountOnTap(UserGlobal userGlobal) {
    Get.find<UserController>().timelineInfoTabController.animateTo(1);
    Get.put(StatesController());
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal);
    Get.find<StatesController>().statisticsData.last.userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///user's followers count On tap
  ///
  userFollowersCountOnTap(UserGlobal userGlobal) {
    Get.find<UserController>().timelineInfoTabController.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal);
    Get.find<StatesController>().statisticsData.last.userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }
}
