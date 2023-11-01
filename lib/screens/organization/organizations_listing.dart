import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';
import 'package:select_elect/utils/extra_function.dart';

class OrganizationsListing extends StatelessWidget {
  const OrganizationsListing({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 4.w,
        ),
        child: Column(
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            Expanded(
              child: partyController.myOrganizations == null
                  ? const Center(
                      child: ListViewShimmer(
                      totalItems: 8,
                    ))
                  : partyController.myOrganizations?.isEmpty == true
                      ? const Align(
                          alignment: Alignment.center,
                          child: NoPoliticianExist(
                            title: AppTexts.noOrganizationFound,
                            subTitle: AppTexts.addOrganization,
                          ))
                      : ListView.builder(
                          itemCount:
                              partyController.myOrganizations?.length ?? 0,
                          controller: partyController
                              .organizationsListingScrollController,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemBuilder: (context, index) {
                            return PoliticiansListingItem(
                              imagePath: partyController.myOrganizations?[index]
                                      .page?.profileImage ??
                                  '',
                              title:
                                  partyController.myOrganizations?[index].name,
                              onPressed: () {
                                partyController.partyDetail = null;
                                partyController.isPublic.value = false;
                                partyController.update();
                                partyController.getOrganizationDetailRequest(
                                    partyController.myOrganizations![index].id!,
                                    isPrivate: true);
                                Get.toNamed(routeViewPartyScreen,
                                    arguments: true);
                                Get.find<PartyController>()
                                    .updateIsParty(false);
                              },
                              subTitle: partyController
                                  .myOrganizations?[index].page?.address,
                              isImage: true,
                              errorImage: splitFullNameToFirstAndLastName(
                                  partyController
                                          .myOrganizations?[index].name ??
                                      " "),
                              isVerified: partyController
                                          .myOrganizations?[index]
                                          .page
                                          ?.status ==
                                      "verified"
                                  ? true
                                  : false,
                              isPending: partyController.myOrganizations?[index]
                                          .page?.status ==
                                      "non_verified"
                                  ? true
                                  : false,
                            );
                          }),
            ),
          ],
        ),
      );
    });
  }
}
