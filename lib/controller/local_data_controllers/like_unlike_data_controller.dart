import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/page.dart';

class LikeUnLikeDataController extends GetxController implements GetxService {
  ///go to politicians likes listing
  ///
  politicianLikesCountOnTap(Page page, {bool? isPrivate = false}) async {
    Get.find<HomeController>().tabController.animateTo(3);
    Get.put(StatesController());
    await Get.find<StatesController>().updatePageStatesTotalCount(page, PageTypeEnums.Politician);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followings.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Endorsements.name);
    Get.find<StatesController>().getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivate, page.displayName ?? ""],
    )?.then((value) {
      Get.find<StatesController>().statisticsData.removeLast();
      if (Get.find<StatesController>().statisticsData.isEmpty) {
        Get.delete<StatesController>();
        update();
      }
    });
  }

  ///likes listing on tap
  ///
  partyOrgaLikesCountOnTap(Page page, {bool? isPrivateView = false}) async {
    Get.find<PartyController>().isParty.isTrue
        ? Get.find<PartyController>().tabController?.animateTo(3)
        : Get.find<PartyController>().tabController?.animateTo(2);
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
    Get.toNamed(
      routeViewPartyStat,
      arguments: isPrivateView,
    )?.then((value) {
      Get.find<StatesController>().statisticsData.removeLast();
      if (Get.find<StatesController>().statisticsData.isEmpty) {
        Get.delete<StatesController>();
        update();
      }
    });
  }

  ///
  /// business likes listing on tap
  businessLikesCountOnTap(Page page, {bool? isPrivate = false}) async {
    Get.find<VendorController>().tabController?.animateTo(1);
    Get.put(StatesController());
    await Get.find<StatesController>().updatePageStatesTotalCount(page, PageTypeEnums.Business);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.toNamed(
      routeViewVendorStats,
      arguments: isPrivate,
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
