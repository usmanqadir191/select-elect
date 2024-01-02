import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddPartyManifesto extends StatelessWidget {
  final bool? showAppBar;

  const AddPartyManifesto({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: showAppBar == true
          ? customAppBar(
              showBackButton: true,
            )
          : null,
      body: GetBuilder<PartyController>(builder: (partyController) {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.manifesto,
                    style: AppTextStyle.headingsH5,
                  ),
                  Text(
                    "*",
                    style: AppTextStyle.headingsH5
                        .copyWith(color: AppColors.secondary500),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              if (partyController.localAddParty.value.manifesto != null ||
                  (partyController.partyDetail?.manifesto != null &&
                      partyController.partyDetail?.manifesto != ""))
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(kBorderRadius8),
                  ),
                  width: double.infinity,
                  height: 164.h,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 2.w, vertical: 2.h),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(kBorderRadius8),
                            child: partyController
                                        .localAddParty.value.manifesto ==
                                    null
                                ? const PDF(
                                        enableSwipe: false,
                                        fitEachPage: false,
                                        pageFling: false,
                                        pageSnap: false)
                                    .fromUrl(
                                    addBaseUrlToImagePath(partyController
                                        .partyDetail!.manifesto!),
                                    placeholder: (progress) => Center(
                                        child: Text(
                                            '${AppTexts.loading} $progress %')),
                                    errorWidget: (error) =>
                                        Center(child: Text(error.toString())),
                                  )
                                : const PDF(
                                        enableSwipe: false,
                                        fitEachPage: false,
                                        pageFling: false,
                                        pageSnap: false)
                                    .fromPath(
                                    partyController
                                        .localAddParty.value.manifesto!.path,
                                  ),
                          )),
                      Padding(
                        padding: const EdgeInsets.all(1),
                        child: Container(
                          width: Get.width,
                          decoration: BoxDecoration(
                              color: AppColors.primary100,
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(kBorderRadius8),
                                  bottomRight:
                                      Radius.circular(kBorderRadius8))),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 12.h, horizontal: 16.w),
                            child: Text(
                              partyController.localAddParty.value.manifesto ==
                                      null
                                  ? partyController.partyDetail!.manifesto
                                      .toString()
                                      .split("/")
                                      .toList()
                                      .last
                                  : partyController
                                      .localAddParty.value.manifesto!.path
                                      .toString()
                                      .split("/")
                                      .toList()
                                      .last,
                              style: AppTextStyle.bodySmallRegular,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          top: 8.h,
                          right: 8.h,
                          child: CommonIconButton(
                            borderRadius: kBorderRadius400,
                            showBorder: false,
                            fillColor: AppColors.statesError100,
                            svg: AppAssets.delete,
                            onTap: () async {
                              if (partyController.partyDetail?.manifesto !=
                                      null &&
                                  partyController.partyDetail?.manifesto !=
                                      "") {
                                GeneralResponseModel? response =
                                    await partyController
                                        .uploadUpdateManifestoRequest(
                                            partyController
                                                .selectedPartyId.value,
                                            null);
                                if (response?.status?.success == true) {
                                  Get.back();
                                  partyController.partyDetail?.manifesto = null;
                                }
                              } else {
                                partyController.localAddParty.value.manifesto =
                                    null;
                              }
                              partyController.update();
                            },
                          ))
                    ],
                  ),
                )
              else
                AddMediaPlaceholder(
                  onPressed: () async {
                    partyController.pickManifestoFile();
                  },
                  height: 160.h,
                  width: 358.w,
                  isAddMore: false,
                  iconPath: AppAssets.add,
                  textStyle: AppTextStyle.bodySmallRegular
                      .copyWith(color: AppColors.generalSecondary),
                  iconColor: AppColors.primary700,
                  title: AppTexts.manifestoTitle,
                ),
              if (showAppBar == true)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: MainButton(
                          onTap: () async {
                            if (partyController.localAddParty.value.manifesto !=
                                null) {
                              await partyController
                                  .uploadUpdateManifestoRequest(
                                      partyController.partyDetail!.id!,
                                      partyController
                                          .localAddParty.value.manifesto!);
                            }
                          },
                          isActive: true,
                          title: AppTexts.update),
                    ),
                  ],
                ),
              WidgetSpacer(
                height: Platform.isIOS ? 32.h : 16.h,
              ),
            ],
          ),
        );
      }),
    );
  }
}
