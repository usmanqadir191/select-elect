import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonRadioTile extends StatelessWidget {
  final String selectedValue;
  final String? title;
  final String radioButtonValue;
  final bool isImageRequired;
  final void Function() onPressed;
  final double? height;

  const CommonRadioTile({
    super.key,
    required this.selectedValue,
    required this.radioButtonValue,
    required this.isImageRequired,
    required this.onPressed,
    this.height,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  selectedValue == radioButtonValue
                      ? AppAssets.checkedRadio1
                      : AppAssets.unchecked,
                  height: height ?? 24.h,
                ),
                WidgetSpacer(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (isImageRequired == true)
                            ClipOval(
                                child: Image.asset(
                              AppAssets.candidate1,
                              width: 40.w,
                              height: 40.w,
                              fit: BoxFit.cover,
                            )),
                          if (isImageRequired == true)
                            WidgetSpacer(
                              width: 16.w,
                            ),
                          Text(
                            title ?? radioButtonValue,
                            style: AppTextStyle.bodyNormalRegular,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
