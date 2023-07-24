import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class EditProfileOfListItem extends StatelessWidget {
  final String heading, items;
  final Function()? onTap;
  const EditProfileOfListItem(
      {super.key, required this.heading, required this.items, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    heading,
                    style: AppTextStyle.bodySmallRegular,
                  ),
                  Text(
                    items,
                    style: AppTextStyle.bodySmallRegular
                        .copyWith(color: AppColors.generalSecondary),
                  ),
                ],
              ),
              SvgPicture.asset(AppAssets.angleRight)
            ],
          ),
        ),
      ),
    );
  }
}
