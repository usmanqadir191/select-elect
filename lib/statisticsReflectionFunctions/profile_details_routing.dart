import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';

class ProfileDetailsRouting {
  ///go to profile details
  ///
  goToProfileDetailsFromPosts(UserGlobal user) {
    if (user.pageId == null) {
      Get.put(ProfileViewController());
      Get.find<ProfileViewController>().goToUserDetailsScreen(user.id!,
          isPublicView: user.id != Get.find<UserController>().userModel.value.id! ? true : false,
          removeController: true);
    } else if (user.page?.pageableType == PageTypeEnums.Politician.name) {
      Get.put(PoliticianController(
          isPrivateView: user.page?.createdBy != Get.find<UserController>().userModel.value.id
              ? true.obs
              : false.obs));

      Get.find<PoliticianController>().goToMyPoliticianDetailScreen(
          user.page?.createdBy != Get.find<UserController>().userModel.value.id ? true : false,
          user.page!.pageableId ?? 0);
    } else if (user.page?.pageableType == PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
      Get.find<DiscoverSearchController>().goToPartyDetailsScreen(
        user.page!.pageableId!,
        user.page!.id!,
        isPrivate:
            user.page!.createdBy != Get.find<UserController>().userModel.value.id! ? false : true,
      );
    } else if (user.page?.pageableType == PageTypeEnums.Organization.name) {
      Get.find<DiscoverSearchController>().goToOrganizationDetailsScreen(
        user.page!.pageableId!,
        user.page!.id!,
        isPrivate:
            user.page!.createdBy != Get.find<UserController>().userModel.value.id! ? false : true,
      );
    } else if (user.page?.pageableType == PageTypeEnums.Business.name) {
      Get.find<DiscoverSearchController>().goToVendorDetailsScreen(
        user.page!.pageableId!,
        user.page!.id!,
        isPrivate:
            user.page!.createdBy != Get.find<UserController>().userModel.value.id! ? false : true,
      );
    } else if (user.page?.pageableType == PageTypeEnums.Event.name) {
      Get.put(EventController());
      Get.find<AppConfigController>().getAllCategoryApi();
      Get.find<EventController>().goToEventDetail(user.id!, user.page!.pageableId!,
          isPublic: user.page!.createdBy != Get.find<UserController>().userModel.value.id ? 1 : 0);
    }
  }
}
