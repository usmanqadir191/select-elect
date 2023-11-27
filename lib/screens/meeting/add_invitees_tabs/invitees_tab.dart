import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/common_radio_buttonn.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class InviteesTab extends StatelessWidget {
  const InviteesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: [
        CommonTextFieldNewWithLabel(
          outerLabelText: "",
          hintText: "Search person to add",
          autoFocused: false,
          showLabel: false,
          disableBorder: true,
          textInputAction: TextInputAction.next,
          prefixSvg: AppAssets.search,
          prefixPadding: EdgeInsets.only(
            left: 4.w,
          ),
          capitalization: TextCapitalization.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 90.w, vertical: 12.h),
          onSaved: (value) {
            //authenticationController.updateUserLocaleModel(value, UserDataEnums.email);
          },
          validator: (value) {
            return null;
          },
          onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
          onChanged: (value) {},
          filled: true,
          fillColor: AppColors.generalBG1,
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.members,
                style: AppTextStyle.headingH6,
              ),
              ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      children: [
                        const CommonRadioButton(selected: false),
                        WidgetSpacer(
                          width: 16.w,
                        ),
                        ClipOval(
                          child: CommonCacheNetworkLetter(
                            imgUrl: addBaseUrlToImagePath(""),
                            width: 40.h,
                            height: 40.h,
                            errorImg:
                                splitFullNameToFirstAndLastName("Samra Shafie" ?? ""),
                            isPending: false,
                          ),
                        ),
                        WidgetSpacer(
                          width: 16.w,
                        ),
                        Column(
                          children: [
                            Text(
                              "Cory Skinner",
                              style: AppTextStyle.bodySmallRegular,
                            ),
                            Text(
                              "Designation",
                              style: AppTextStyle.bodySmallRegular
                                  .copyWith(color: AppColors.generalSecondary),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
