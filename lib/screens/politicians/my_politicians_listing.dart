import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';
import 'package:select_elect/utils/extra_function.dart';

///politicians listing
///
class MyPoliticiansListing extends StatelessWidget {
  const MyPoliticiansListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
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
              child: politicianController.globalPoliticians == null
                  ? const ListViewShimmer(
                      totalItems: 8,
                    )
                  : politicianController.globalPoliticians!.isEmpty
                      ?

                      ///no politician
                      ///found widget
                      Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: const NoPoliticianExist(
                              title: AppTexts.noPoliticianFound,
                              subTitle: AppTexts.addPolitician,
                            ),
                          ))
                      : ListView.builder(
                          controller: politicianController
                              .myPoliticiansScrollController,
                          itemCount:
                              politicianController.globalPoliticians?.length ??
                                  0,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemBuilder: (context, index) {
                            return PoliticiansListingItem(
                              onPressed: () {
                                politicianController.politicianDetail = null;
                                politicianController
                                    .clearLocaleExperiencesFormsAndListing();
                                politicianController.getPoliticianDetailRequest(
                                    politicianController
                                        .globalPoliticians![index].id!,
                                    isPrivate: true);

                                ///TODO of go to politician profile's private view
                                Get.toNamed(routeHomePoliticianProfile,
                                    arguments: true);
                              },
                              imagePath: politicianController
                                      .globalPoliticians?[index]
                                      .page
                                      ?.profileImage ??
                                  "",
                              title:
                                  "${politicianController.globalPoliticians![index].firstName} ${politicianController.globalPoliticians![index].lastName}",
                              isImage: true,
                              errorImage: getFirstLetterOfNames(
                                  politicianController.globalPoliticians![index]
                                          .firstName ??
                                      "",
                                  politicianController
                                          .globalPoliticians![index].lastName ??
                                      ""),
                              subTitle: politicianController
                                  .globalPoliticians?[index].page?.address,
                              isPending: politicianController
                                          .globalPoliticians?[index]
                                          .page
                                          ?.status ==
                                      "non_verified"
                                  ? true
                                  : false,
                              isVerified: politicianController
                                          .globalPoliticians?[index]
                                          .page
                                          ?.isOfficial ==
                                      1
                                  ? true
                                  : false,
                            );
                          }),
            ),
            WidgetSpacer(
              height: 20.h,
            ),
          ],
        ),
      );
    });
  }
}
