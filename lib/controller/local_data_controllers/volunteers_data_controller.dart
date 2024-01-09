import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class VolunteersDataController extends GetxController implements GetxService {
  ///politician volunteers count On tap
  ///
  politicianVolunteersCountOnTap(Page page, {isPrivate = false, bool? isFromDrawer = false}) async {
    Get.put(StatesController());
    await Get.find<StatesController>().updatePageStatesTotalCount(page, PageTypeEnums.Politician);
    if (isFromDrawer == false) {
      Get.find<HomeController>().tabController.animateTo(4);
    }
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>().getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Endorsements.name);
    if (isFromDrawer == false) {
      Get.toNamed(
        routePoliticianProfileStats,
        arguments: [isPrivate, page.displayName ?? ""],
      );
    } else {
      Get.toNamed(routeDrawerVolunteer, arguments: true);
    }
  }

  ///party's organization's volunteers count on tap
  ///
  partyOrganizationVolunteersCountOnTap(Page page,
      {bool? isPrivateView = false, isFromDrawer = false}) async {
    if (isFromDrawer == false) {
      Get.find<PartyController>().isParty.isTrue
          ? Get.find<PartyController>().tabController?.animateTo(4)
          : Get.find<PartyController>().tabController?.animateTo(3);
    }

    Get.put(StatesController());
    await Get.find<StatesController>()
        .updatePageStatesTotalCount(page, PageTypeEnums.Political_Party);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    if (Get.find<PartyController>().isParty.isTrue) {
      Get.find<StatesController>()
          .getStatesListing(page.user!.id!, action: StatesEnums.Endorsements.name);
    }
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Endorsed.name);
    Get.find<StatesController>().getStatesListing(page.id!, action: StatesEnums.Volunteers.name);

    if (isFromDrawer == false) {
      Get.toNamed(
        routeViewPartyStat,
        arguments: isPrivateView,
      );
    } else {
      Get.toNamed(routeDrawerVolunteer, arguments: true);
    }
  }

  ///User's volunteered count on tap
  ///
  userVolunteeredCountOnTap(UserGlobal userGlobal) async {
    Get.find<UserController>().timelineInfoTabController.animateTo(3);
    Get.put(StatesController());
    await Get.find<StatesController>().updateUserStatesTotalCount(userGlobal, PageTypeEnums.User);
    Get.find<StatesController>().statisticsData.last.userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
          Get.find<StatesController>().update();
        }
      }
    });
  }
}
