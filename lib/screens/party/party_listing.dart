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

class PartyListing extends StatelessWidget {
  const PartyListing({super.key});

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
              child: partyController.myParties == null
                  ? const Center(
                      child: ListViewShimmer(
                      totalItems: 8,
                    ))
                  : partyController.myParties!.isEmpty
                      ? const Align(
                          alignment: Alignment.center,
                          child: NoPoliticianExist(
                            title: AppTexts.noPartyFound,
                            subTitle: AppTexts.addParty,
                          ))
                      : ListView.builder(
                          controller:
                              partyController.partyListingScrollController,
                          itemCount: partyController.myParties?.length ?? 0,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemBuilder: (context, index) {
                            return PoliticiansListingItem(
                              imagePath: partyController
                                      .myParties?[index].page?.profileImage ??
                                  "",
                              title: partyController.myParties?[index].name,
                              onPressed: () {
                                partyController.partyDetail = null;
                                partyController.selectedPartyId.value =
                                    partyController.myParties![index].id!;
                                partyController.update();
                                partyController.getPartyDetailRequest(
                                    partyController.myParties![index].id!);
                                Get.toNamed(routeViewPartyScreen,
                                    arguments: true);
                                Get.find<PartyController>().updateIsParty(true);
                              },
                              subTitle: partyController
                                  .myParties?[index].page?.address,
                              isImage: true,
                              errorImage: splitFullNameToFirstAndLastName(
                                  partyController.myParties?[index].name ?? ""),
                              isVerified: partyController
                                          .myParties?[index].page?.isOfficial ==
                                      1
                                  ? true
                                  : false,
                              isPending: partyController
                                          .myParties?[index].page?.status ==
                                      "non_verified"
                                  ? true
                                  : false,
                            );
                          }),
            ),

            ///no politician
            ///found widget
            // const Expanded(
            //     child: Align(
            //         alignment: Alignment.center,
            //         child: NoPoliticianExist(
            //           title: AppTexts.noPartyFound,
            //           subTitle: AppTexts.addParty,
            //         ))),
          ],
        ),
      );
    });
  }
}
