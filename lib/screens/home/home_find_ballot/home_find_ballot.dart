import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/home_warning_msg.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class HomeFindBallot extends StatelessWidget {
  const HomeFindBallot({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        id: "close_home_pop",
        builder: (
          homeController,
        ) {
          return SingleChildScrollView(
            child: Column(
              children: [
                if (homeController.isClose.isFalse)
                  HomeWarningMSG(
                    showSecondaryText: true,
                    closeOnTap: () {
                      homeController.isClose.value = true;
                      homeController.update();
                      // homeController.closeHomePopUp(true);
                    },
                  ),
                WidgetSpacer(
                  height: 12.h,
                ),
                Form(
                  key: homeController.formKey,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTexts.findYourBallot,
                          style: AppTextStyle.headingH6,
                        ),
                        WidgetSpacer(
                          height: 24.h,
                        ),
                        // CommonTextFieldNewWithLabel(
                        //   initialText: homeController.findYourBallotAddress.value,
                        //   hintText: "Arizona,USA",
                        //   outerLabelText: AppTexts.location,
                        //   onSaved: (value) {
                        //     homeController.findYourBallotAddress.value =
                        //         value ?? "";
                        //     homeController.update();
                        //   },
                        //   validator: (value) {
                        //     return simpleValidator(value, null);
                        //   },
                        //   onChanged: (dynamic value) {
                        //     homeController.findYourBallotAddress.value = value;
                        //     homeController.update();
                        //   },
                        //   suffixSvg: AppAssets.marker,
                        // ),
                        SizedBox(
                          height: 50.h,
                          child: GooglePlaceAutoCompleteTextField(
                            textEditingController:
                                homeController.addressSearchController,
                            googleAPIKey:
                                "AIzaSyCNbXXyMiOPWI58Rxm6Pj8AxnJ_ytYKToU",
                            textStyle: AppTextStyle.bodyNormalRegular
                                .copyWith(height: 1.6),
                            inputDecoration: InputDecoration(
                                isDense: true,
                                focusedBorder: InputBorder.none,
                                hintStyle: AppTextStyle.bodyNormalRegular
                                    .copyWith(
                                        color: AppColors.generalPlaceHolder,
                                        fontSize: 14.sp),
                                hintText: "Kansas, USA",
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 6.w, vertical: 0.h),
                                enabledBorder: InputBorder.none,
                                border: InputBorder.none,
                                errorBorder: InputBorder.none,
                                suffixIcon: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      child: Center(
                                        child: SvgPicture.asset(
                                          AppAssets.marker,
                                          height: 18.w,
                                          width: 18.w,
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                            isCrossBtnShown: false,
                            debounceTime: 800,
                            // default 600 ms,
                            countries: const ["US"],
                            // optional by default null is set
                            isLatLngRequired: true,
                            // if you required coordinates from place detail
                            getPlaceDetailWithLatLng: (Prediction prediction) {
                              // this method will return latlng with place detail
                              print("placeDetails ${prediction.lng}");
                              homeController.update();
                            },
                            // this callb
                            // ack is called when isLatLngRequired is true
                            itemClick: (Prediction prediction) {
                              homeController.addressSearchController.text =
                                  prediction.description!;
                              homeController.addressSearchController.selection =
                                  TextSelection.fromPosition(TextPosition(
                                      offset:
                                          prediction.description?.length ?? 0));
                            },
                            // if we want to make custom list item builder
                            itemBuilder:
                                (context, index, Prediction prediction) {
                              return Container(
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    Expanded(
                                        child:
                                            Text(prediction.description ?? ""))
                                  ],
                                ),
                              );
                            },
                            // if you want to add separator between list items
                            seperatedBuilder: const Divider(),
                            // want to show close icon
                          ),
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),
                        GetBuilder<AppConfigController>(
                            builder: (appConfigController) {
                          return CommonDropdownFormField(
                            label: AppTexts.electionYear,
                            hintText: Text(
                              AppTexts.yearY,
                              style: AppTextStyle.bodyNormalRegular.copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.generalPlaceHolder),
                            ),
                            items: (appConfigController.dbYears)
                                .map((String item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: AppTextStyle.bodyNormalRegular
                                            .copyWith(fontSize: 16.sp),
                                        // overflow: TextOverflow.ellipsis,
                                      ),
                                    ))
                                .toList(),
                            value: homeController.findYourBallotYear,
                            onChanged: (dynamic value) {
                              homeController.findYourBallotYear = value;
                              homeController.update();
                              return null;
                            },
                            validator: (value) {
                              return simpleValidator(value, null);
                            },
                            onSaved: (dynamic value) {
                              homeController.findYourBallotYear = value;
                              homeController.update();
                              return null;
                            },
                          );
                        }),
                        WidgetSpacer(
                          height: 24.h,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: MainButton(
                            title: AppTexts.search,
                            isActive: true,
                            titleStyle: AppTextStyle.bodyNormalBold.copyWith(
                                fontSize: 16.sp, color: AppColors.background),
                            onTap: () {
                              if (homeController.formKey.currentState!
                                  .validate()) {
                                homeController.formKey.currentState!.save();
                                homeController.findYourBallotListing = [];
                                homeController.update();
                                if (homeController.addressSearchController.text
                                        .isNotEmpty &&
                                    (homeController
                                            .findYourBallotYear?.isNotEmpty ??
                                        false)) {
                                  homeController.getFindYourBallotRequest(
                                      homeController
                                          .addressSearchController.text,
                                      homeController.findYourBallotYear!);
                                } else {
                                  Util.showErrorSnackBar(
                                      "Add an address to proceed");
                                }
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
