import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class EditProfilePic extends StatelessWidget {
  final String iconUrl, heading;
  final Function()? onTap;
  const EditProfilePic(
      {super.key, required this.iconUrl, required this.heading, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56.h,
            height: 56.h,
            decoration: const BoxDecoration(
              color: AppColors.primary100,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              iconUrl,
              width: 24.w,
              height: 24.w,
              fit: BoxFit.scaleDown,
            ),
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Text(
            heading,
            style: AppTextStyle.bodyNormalBold,
          )
        ],
      ),
    );
  }
}
