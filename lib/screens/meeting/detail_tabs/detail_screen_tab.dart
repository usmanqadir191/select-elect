import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/selected_media/selected_image.dart';
import 'package:select_elect/screens/components/shimmer/meeting_detail_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class DetailScreenTab extends StatelessWidget {
  const DetailScreenTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (meetingController.meetingDetails == null)
              const MeetingDetailShimmer()
            else if (meetingController.meetingDetails != null &&
                meetingController.meetingDetails?.id == null)
              const NoDataFound(
                  title: AppTexts.meetingDetailsNotFound,
                  subTitle: AppTexts.meetingDetailsNotFoundDescription)
            else
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Text(
                      meetingController.meetingDetails!.meetingAgenda!,
                      style: AppTextStyle.headingsH5,
                    ),
                    GestureDetector(
                      onTap: () async {
                        if (meetingController.meetingDetails?.meetingLink != null) {
                          await functionToLaunchURL(
                              meetingController.meetingDetails?.meetingLink ?? "");
                        } else {
                          if (Platform.isIOS) {
                            launchMapIOS(context,
                                address:
                                    "${meetingController.meetingDetails?.meetingVenue?.address}");
                          } else {
                            openMap("${meetingController.meetingDetails?.meetingVenue?.address}");
                          }
                        }
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    meetingController.meetingDetails?.meetingLink != null
                                        ? AppAssets.urlLinkSvg
                                        : AppAssets.marker,
                                    width: 16.h,
                                    height: 16.h,
                                  ),
                                  WidgetSpacer(
                                    width: 16.h,
                                  ),
                                  meetingController.meetingDetails?.meetingLink != null
                                      ? Expanded(
                                          child: Text(
                                            meetingController.meetingDetails?.meetingLink ?? "",
                                            style: AppTextStyle.bodyNormalRegular,
                                          ),
                                        )
                                      : Expanded(
                                          child: Text(
                                            meetingController
                                                    .meetingDetails?.meetingVenue?.address ??
                                                "",
                                            style: AppTextStyle.bodyNormalRegular,
                                          ),
                                        ),
                                ],
                              ),
                            ),
                            SvgPicture.asset(
                              AppAssets.arrowForward,
                              width: 16.h,
                              height: 16.h,
                              fit: BoxFit.scaleDown,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppAssets.clockSvg,
                            width: 16.h,
                            height: 16.h,
                          ),
                          WidgetSpacer(
                            width: 16.h,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${functionToFormatTheDate(meetingController.meetingDetails?.date ?? "", [
                                      "dd",
                                      " ",
                                      "M",
                                    ])} at ${formatMeetingTime(meetingController.meetingDetails?.startTime ?? "00:00:00")} – ${formatMeetingTime(meetingController.meetingDetails?.endTime ?? "00:00:00")}",
                                style: AppTextStyle.bodyNormalRegular,
                              ),
                              if (isExpired(meetingController.meetingDetails!.date!,
                                  meetingController.meetingDetails!.endTime))
                                Text(
                                  AppTexts.meetingHasEnded,
                                  style: AppTextStyle.captionRegular
                                      .copyWith(color: AppColors.statesError500),
                                )
                            ],
                          ),
                        ],
                      ),
                    ),
                    // if (Get.find<MeetingController>().meetingDetails?.createdBy ==
                    //     Get.find<UserController>().userModel.value.id)
                    //   WidgetSpacer(
                    //     height: 16.h,
                    //   ),
                    // if (meetingController.meetingDetails?.meetingMinutes != null &&
                    //     meetingController.meetingDetails!.meetingMinutes!.isNotEmpty)
                    //   Container(
                    //     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    //     decoration: BoxDecoration(
                    //         color: AppColors.primary100, borderRadius: BorderRadius.circular(8)),
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Text(
                    //           AppTexts.meetingMinutes,
                    //           style: AppTextStyle.headingH6,
                    //         ),
                    //         WidgetSpacer(
                    //           height: 8.h,
                    //         ),
                    //         GeneralExpandableText(
                    //           onTap: () {
                    //             meetingController.updateMeetingMinutesSeeMore(true);
                    //           },
                    //           lessOnTap: () {
                    //             meetingController.updateMeetingMinutesSeeMore(false);
                    //           },
                    //           mainTextStyle: AppTextStyle.bodyNormalRegular,
                    //           isExpanded: meetingController.meetingMeetingSeeMore.value,
                    //           text: meetingController.meetingDetails!.meetingMinutes ?? "",
                    //           lineHeight: 1.5,
                    //         ),
                    //       ],
                    //     ),
                    //   )
                    //
                    // // CommonInfoNote(
                    // //     title: AppTexts.meetingMinutes,
                    // //     description: meetingController.meetingDetails!.meetingMinutes)
                    // else if (meetingController.meetingDetails?.createdBy ==
                    //         Get.find<UserController>().userModel.value.id &&
                    //     isExpired(meetingController.meetingDetails!.date!,
                    //         meetingController.meetingDetails!.endTime))
                    //   MainButton(
                    //     title: AppTexts.sendMeetingMinut,
                    //     isActive: true,
                    //     onTap: () {
                    //       Get.toNamed(routeSendMinutesOfMeeting);
                    //     },
                    //   ),
                    // if (meetingController.meetingDetails?.createdBy ==
                    //     Get.find<UserController>().userModel.value.id)
                    //   if (isExpired(meetingController.meetingDetails!.date!,
                    //           meetingController.meetingDetails!.endTime) ==
                    //       false)
                    //     Container(
                    //       margin: EdgeInsets.symmetric(vertical: 8.h),
                    //       child: MainButtonWithIcon(
                    //         onTap: () {
                    //           meetingController
                    //               .dataAssignmentToUpdateMeeting(meetingController.meetingDetails!);
                    //         },
                    //         title: AppTexts.editMeeting,
                    //         iconPath: AppAssets.editSvg,
                    //         isOutlined: true,
                    //         isActive: true,
                    //         isBefore: true,
                    //         iconHeight: 15.94.h,
                    //         iconWidth: 15.94.w,
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //       ),
                    //     ),
                    // WidgetSpacer(
                    //   height: 12.h,
                    // ),
                    // Text(
                    //   AppTexts.hostedBy,
                    //   style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.generalSecondary),
                    // ),
                    Container(
                      margin: EdgeInsets.only(top: 8.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CommonCacheNetworkLetter(
                            imgUrl: addBaseUrlToImagePath(
                                meetingController.meetingDetails?.meetingHost?.profileImage),
                            width: 24.h,
                            height: 24.h,
                            errorImg: splitFullNameToFirstAndLastName(
                                "${meetingController.meetingDetails?.meetingHost?.firstName} ${meetingController.meetingDetails?.meetingHost?.lastName ?? ""}"),
                            isPending: false,
                            showPadding: false,
                          ),
                          WidgetSpacer(
                            width: 16.w,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "${AppTexts.hostedBy}: ",
                                style: AppTextStyle.bodySmallMedium,
                              ),
                              Text(
                                "${meetingController.meetingDetails?.meetingHost?.firstName}${meetingController.meetingDetails?.meetingHost?.lastName != null ? (" ${meetingController.meetingDetails!.meetingHost!.lastName!}") : ""} ${meetingController.meetingDetails!.meetingHost!.id == Get.find<UserController>().userModel.value.id ? "(you)" : ""}",
                                style: AppTextStyle.bodySmallMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    WidgetSpacer(
                      height: 6.h,
                    ),
                    if (isExpired(meetingController.meetingDetails!.date!,
                        meetingController.meetingDetails!.endTime))
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(
                            height: 24.h,
                            color: AppColors.generalPrimary.withOpacity(0.3),
                          ),
                          Text(AppTexts.meetingMinutes, style: AppTextStyle.headingH6),
                          if (meetingController.meetingDetails?.meetingMinutes != null &&
                              meetingController.meetingDetails!.meetingMinutes!.isNotEmpty)
                            Column(
                              children: [
                                WidgetSpacer(
                                  height: 16.h,
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                  decoration: BoxDecoration(
                                      color: AppColors.primary100,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      GeneralExpandableText(
                                        onTap: () {
                                          meetingController.updateMeetingMinutesSeeMore(true);
                                        },
                                        lessOnTap: () {
                                          meetingController.updateMeetingMinutesSeeMore(false);
                                        },
                                        mainTextStyle: AppTextStyle.bodyNormalRegular,
                                        isExpanded: meetingController.meetingMeetingSeeMore.value,
                                        text:
                                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit."
                                            "Pellentesque iaculis erat ut massa blandit, tristique aliquam ante pulvinar."
                                            "Nullam tempor erat eget nulla euismod sagittis."
                                            "In sit amet sem nec nulla porttitor pulvinar."
                                            "Nunc quis augue venenatis, suscipit lacus et, tempor justo."
                                            "Sed at dui tempor, posuere risus vitae, tempor nulla."
                                            "Proin quis sapien et mauris sodales feugiat non consectetur diam."
                                            "Quisque efficitur enim sit amet tincidunt consectetur."
                                            "Nulla semper erat et volutpat porta."
                                            "Nam ac purus sit amet ex aliquet sodales."
                                            "Phasellus id nisi finibus, aliquam eros at, porta quam."
                                            " In at massa faucibus, fermentum ipsum viverra, scelerisque odio."
                                            "Integer et sapien sollicitudin, commodo mauris sollicitudin, maximus velit."
                                            "Cras finibus tortor finibus consectetur faucibus."
                                            "Suspendisse id purus maximus ante egestas ultrices."
                                            "Praesent vitae quam faucibus, ornare metus non, dignissim urna."
                                            "Nunc non magna id libero convallis elementum."
                                            "Nam interdum diam id diam gravida convallis sit amet sit amet purus."
                                            " Maecenas venenatis sapien non lacinia tincidunt.",
                                        lineHeight: 1.5,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          else if (meetingController.meetingDetails?.createdBy ==
                                  Get.find<UserController>().userModel.value.id &&
                              isExpired(meetingController.meetingDetails!.date!,
                                  meetingController.meetingDetails!.endTime))
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                WidgetSpacer(
                                  height: 12.h,
                                ),
                                MainButton(
                                  title: AppTexts.sendMeetingMinut,
                                  isActive: true,
                                  onTap: () {
                                    Get.toNamed(routeSendMinutesOfMeeting);
                                  },
                                ),
                              ],
                            ),
                        ],
                      ),
                    WidgetSpacer(
                      height: 6.h,
                    ),
                    Divider(
                      height: 24.h,
                      color: AppColors.generalPrimary.withOpacity(0.3),
                    ),
                    if (meetingController.meetingDetails?.description != null)
                      Text(AppTexts.aboutTheMeeting, style: AppTextStyle.headingH6),
                    if (meetingController.meetingDetails?.description != null)
                      WidgetSpacer(
                        height: 8.h,
                      ),
                    if (meetingController.meetingDetails?.description != null)
                      GeneralExpandableText(
                        max: (meetingController.meetingDetails?.description?.length ?? 0) < 150
                            ? 1
                            : 0.260,
                        text: meetingController.meetingDetails?.description,
                        isExpanded: meetingController.meetingDetailSeeMore.value,
                        mainTextStyle: AppTextStyle.bodyNormalRegular,
                        onTap: () {
                          meetingController.updateMeetingDetailSeeMore(true);
                        },
                        lessOnTap: () {
                          meetingController.updateMeetingDetailSeeMore(false);
                        },
                      ),
                    WidgetSpacer(
                      height: 12.h,
                    ),
                    if (meetingController.meetingDetails!.attachments != null &&
                        meetingController.meetingDetails!.attachments!.isNotEmpty)
                      Text(AppTexts.attachments, style: AppTextStyle.headingH6),
                    if (meetingController.meetingDetails!.attachments != null &&
                        meetingController.meetingDetails!.attachments!.isNotEmpty)
                      WidgetSpacer(
                        height: 8.h,
                      ),
                    if (meetingController.meetingDetails!.attachments != null &&
                        meetingController.meetingDetails!.attachments!.isNotEmpty)
                      GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisExtent: 140.h,
                              crossAxisSpacing: 8.h,
                              mainAxisSpacing: 8.h),
                          itemBuilder: (BuildContext context, int index) {
                            return ImageSelectedWidget(
                              showDownload: true,
                              networkImagePath:
                                  meetingController.meetingDetails!.attachments![index].mediaPath,
                              previewOnTap: () {
                                ///TODO of meeting media preview

                                Get.find<MediaPreviewController>().updateImageUrl(meetingController
                                        .meetingDetails!.attachments![index].mediaPath ??
                                    "");
                                Get.find<MediaPreviewController>().update();
                                Get.toNamed(routeImagePreview);
                              },
                              onTap: () async {
                                downloadMediaToDevice(meetingController.meetingDetails!.attachments!
                                    .map((e) => addBaseUrlToImagePath(e.mediaPath.toString()))
                                    .toList());
                              },
                            );
                          },
                          itemCount: meetingController.meetingDetails?.attachments?.length ?? 0),

                    // WidgetSpacer(
                    //   height: 6.h,
                    // ),

                    WidgetSpacer(
                      height: 30.h,
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    });
  }
}
