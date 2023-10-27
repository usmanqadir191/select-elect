import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/common_user_Card/common_user_card.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/education_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/social_media_accordion.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

class ViewPartyDetailTab extends StatelessWidget {
  final List<List<String>>? detailList;

  const ViewPartyDetailTab({super.key, this.detailList});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      String? emails() {
        if (partyController.partyDetail?.page?.email?.isNotEmpty ?? false) {
          String emails = '';
          partyController.partyDetail?.page?.email?.map((e) {
            if (emails == "") {
              emails = e;
            } else {
              emails = "$emails, $e";
            }
          }).toList();
          return emails;
        } else {
          return null;
        }
      }

      String? phones() {
        if (partyController.partyDetail?.page?.phoneNumber?.isNotEmpty ??
            false) {
          String phones = '';
          partyController.partyDetail?.page?.phoneNumber?.map((e) {
            if (phones == "") {
              phones = e;
            } else {
              phones = "$phones\n$e";
            }
          }).toList();
          return phones;
        } else {
          return null;
        }
      }

      return ListView(
        shrinkWrap: true,
        clipBehavior: Clip.none,
        children: [
          WidgetSpacer(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: ListView.builder(
              itemCount: partyController.detailList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      partyController.detailList[index][0],
                      style: AppTextStyle.headingH6
                          .copyWith(fontSize: 20.w, height: 1.6),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: GeneralExpandableText(
                        max: partyController.detailList[index][1].length > 190
                            ? 0.24
                            : 1,
                        mainTextStyle: AppTextStyle.bodyNormalRegular,
                        seeTextStyle: AppTextStyle.bodyNormalBold
                            .copyWith(color: AppColors.statesError500),
                        isExpanded: partyController.selectIndex.value == index
                            ? true
                            : false,
                        onTap: () {
                          partyController.updateSelectedIndexOnPartyView(index);
                        },
                        lessOnTap: () {
                          partyController.updateSelectedIndexOnPartyView(null);
                        },
                        text: partyController.detailList[index][1],
                      ),
                    ),
                    WidgetSpacer(
                      height: 6.h,
                    ),
                    if (index < partyController.detailList.length - 1)
                      const CommonDividerLightColor(),
                  ],
                );
              },
            ),
          ),
          if (partyController
              .contactInfoHeadingVisibility(partyController.partyDetail))
            CommonDividerLightColor(
              padding: 16.w,
            ),
          if (partyController
              .contactInfoHeadingVisibility(partyController.partyDetail))
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.contactInfo,
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  if (partyController.partyDetail?.page?.email?.isNotEmpty ==
                          true &&
                      (partyController
                              .partyDetail?.page?.email?[0].isNotEmpty ??
                          false))
                    CommonInfoTile(
                      svg: AppAssets.envelope,
                      data: emails() ?? "",
                      showAngleRight: false,
                    ),
                  if (partyController
                              .partyDetail?.page?.phoneNumber?.isNotEmpty ==
                          true &&
                      (partyController
                              .partyDetail?.page?.phoneNumber?[0].isNotEmpty ??
                          false))
                    CommonInfoTile(
                      svg: AppAssets.phoneSvg,
                      data: phones() ?? "",
                      showAngleRight: false,
                    ),
                  if (partyController.partyDetail?.page?.websiteLink != null)
                    CommonInfoTile(
                      svg: AppAssets.globe,
                      data: partyController.partyDetail!.page!.websiteLink!,
                      showAngleRight: false,
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: SocialMediaAccordion(
                      facebookLink:
                          partyController.partyDetail?.page?.facebookLink,
                      twitterLink:
                          partyController.partyDetail?.page?.twitterLink,
                      linkedInLink:
                          partyController.partyDetail?.page?.linkedInLink,
                      youtubeLink:
                          partyController.partyDetail?.page?.youtubeLink,
                    ),
                  )
                ],
              ),
            ),
          if (partyController.isParty.isTrue &&
              partyController.partyDetail?.manifesto != null)
            Column(
              children: [
                CommonDividerLightColor(
                  padding: 16.w,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        AppTexts.manifesto,
                        style: AppTextStyle.headingH6
                            .copyWith(fontSize: 20.sp, height: 1.6),
                      ),
                    ),
                  ],
                ),
                Container(
                    margin:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.generalTertiary,
                        ),
                        borderRadius: BorderRadius.circular(8.r)),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 2.w, vertical: 2.h),
                          child: Image.asset(
                            "assets/images/pdf.png",
                            height: 160.h,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          width: double.infinity,
                          height: 164.h,
                        ),
                        CommonIconButton(
                          svg: AppAssets.download,
                          onTap: () {},
                          boxShape: BoxShape.circle,
                          fillColor: AppColors.primary100,
                          iconSize: 28.h,
                          padding: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 14.h),
                        ),
                      ],
                    )),
              ],
            ),
          if (partyController.isParty.isTrue &&
              (partyController.associatedPoliticians?.isNotEmpty ?? false))
            Column(
              children: [
                CommonDividerLightColor(
                  padding: 16.w,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppTexts.associatedPolitician,
                        style: AppTextStyle.headingH6,
                      ),
                      Material(
                        color: Colors.white,
                        child: InkWell(
                          onTap: () {
                            ///TODO of see all associated politicians
                          },
                          child: Text(
                            AppTexts.seeAll,
                            style: AppTextStyle.bodySmallBold
                                .copyWith(color: AppColors.secondary500),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                SizedBox(
                  height: 347.h,
                  width: double.infinity,
                  child: partyController.associatedPoliticians == null
                      ? const ListViewShimmer(
                          totalItems: 1,
                        )
                      : partyController.associatedPoliticians!.isEmpty
                          ?

                          ///no politician
                          ///found widget
                          Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: const NoPoliticianExist(
                                  title: AppTexts.noPoliticianFound,
                                  subTitle:
                                      "No politician found associated with this party",
                                ),
                              ))
                          : ListView.builder(
                              controller: partyController
                                  .associatedPoliticiansScrollController,
                              itemCount: partyController
                                      .associatedPoliticians?.length ??
                                  0,
                              shrinkWrap: false,
                              physics: const ClampingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.only(right: 16.w),
                              itemBuilder: (context, index) {
                                return CommonUserCard(
                                  isPolitician: true,
                                  partyName: partyController
                                      .partyDetail?.page?.displayName,
                                  name: partyController
                                          .associatedPoliticians?[index]
                                          .displayName ??
                                      "",
                                  followers: partyController
                                          .associatedPoliticians?[index]
                                          .followersCount
                                          .toString() ??
                                      "0",
                                  imageUrl: partyController
                                          .associatedPoliticians?[index]
                                          .profileImage ??
                                      "",
                                );
                              },
                            ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WidgetSpacer(
                        height: 12.h,
                      ),
                      const CommonDividerLightColor(),

                      if (partyController.partyDetail?.page?.positionOnIssues
                              ?.isNotEmpty ??
                          false)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            WidgetSpacer(
                              height: 6.h,
                            ),
                            CommonDividerLightColor(
                              height: 16.h,
                            ),
                            Text(
                              AppTexts.positionOnIssues,
                              style: AppTextStyle.headingH6
                                  .copyWith(fontSize: 20.sp, height: 1.6),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(vertical: 12.h),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 0.h),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: AppColors.generalTertiary)),
                              child: ListView.builder(
                                itemCount: partyController.partyDetail?.page
                                        ?.positionOnIssues?.length ??
                                    0,
                                shrinkWrap: true,
                                physics: const ClampingScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return CommonExpandable(
                                    isBgRequired: false,
                                    onExpand: () {
                                      partyController
                                              .partyDetail
                                              ?.page
                                              ?.positionOnIssues![index]
                                              .isOpened =
                                          !(partyController
                                              .partyDetail!
                                              .page!
                                              .positionOnIssues![index]
                                              .isOpened!);
                                      partyController.update();
                                    },
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 0.w, vertical: 12.h),
                                    heading: partyController.partyDetail?.page
                                            ?.positionOnIssues?[index].title ??
                                        "",
                                    svgImg: partyController
                                                .partyDetail
                                                ?.page
                                                ?.positionOnIssues![index]
                                                .isOpened ==
                                            true
                                        ? AppAssets.angleUp
                                        : AppAssets.angleDown,
                                    expandData: partyController
                                                .partyDetail
                                                ?.page
                                                ?.positionOnIssues![index]
                                                .isOpened ==
                                            true
                                        ? Container(
                                            margin:
                                                EdgeInsets.only(bottom: 16.h),
                                            child: EducationAccordion(
                                              text: partyController
                                                      .partyDetail
                                                      ?.page
                                                      ?.positionOnIssues![index]
                                                      .description
                                                      ?.description ??
                                                  AppTexts
                                                      .noInformationAvailable,
                                            ))
                                        : const SizedBox(),
                                    showBorder: index ==
                                            partyController.partyDetail!.page!
                                                    .positionOnIssues!.length -
                                                1
                                        ? false
                                        : true,
                                  );
                                },
                              ),
                            )
                          ],
                        ),

                      // Text(
                      //   AppTexts.positionOnIssues,
                      //   style: AppTextStyle.headingH6
                      //       .copyWith(fontSize: 20.sp, height: 1.6),
                      // ),
                      // Container(
                      //   margin: EdgeInsets.symmetric(vertical: 12.h),
                      //   padding: EdgeInsets.symmetric(
                      //       horizontal: 16.w, vertical: 0.h),
                      //   decoration: BoxDecoration(
                      //       borderRadius: BorderRadius.circular(8),
                      //       border:
                      //           Border.all(color: AppColors.generalTertiary)),
                      //   child: ListView.builder(
                      //     itemCount: accordionHeading.length,
                      //     shrinkWrap: true,
                      //     physics: const ClampingScrollPhysics(),
                      //     itemBuilder: (context, index) {
                      //       return CommonExpandable(
                      //         isBgRequired: false,
                      //         onExpand: () {
                      //           // homeController.isSocialOpen.value =
                      //           //     homeController.isSocialOpen.value;
                      //           // homeController.update();
                      //         },
                      //         padding: EdgeInsets.symmetric(
                      //             horizontal: 0.w, vertical: 12.h),
                      //         heading: accordionHeading[index],
                      //         svgImg: AppAssets.angleUp,
                      //         expandData: accordionHeading[index] == "Education"
                      //             ? Container(
                      //                 margin: EdgeInsets.only(bottom: 16.h),
                      //                 child: const EducationAccordion())
                      //             : const SizedBox(
                      //                 height: 0,
                      //               ),
                      //         showBorder: index == accordionHeading.length - 1
                      //             ? false
                      //             : true,
                      //       );
                      //     },
                      //   ),
                      // )
                    ],
                  ),
                ),
              ],
            ),
        ],
      );
    });
  }
}
