import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeFindBallot extends StatelessWidget {
  const HomeFindBallot({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppTexts.findYourBallot,
            style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
          ),
          size24sp,
          CommonTextFieldNewWithLabel(
            outerLabelText: AppTexts.state,
            onSaved: (value) {},
            validator: (value) {},
            suffixSvg: AssetNames.marker,
          ),
          size16sp,
          CommonDropdownFormField(
            label: AppTexts.yearOfElection,
            items: items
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
            onChanged: (var value) {},
          ),
          size24sp,
          MainButton(
            title: "Search",
            isActive: true,
            titleStyle: AppTextStyle.bodyNormalBold
                .copyWith(fontSize: 16.sp, color: AppColors.background),
            onTap: () {
              Get.toNamed(routeHomeBallotResult);
            },
          ),
        ],
      ),
    );
  }
}
