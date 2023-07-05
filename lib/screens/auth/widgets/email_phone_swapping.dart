import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';

class EmailPhoneSwapping extends StatelessWidget {
  final Function()? onEmailTap;
  final Function()? onPhoneTap;
  final bool isEmailSelected;

  const EmailPhoneSwapping(
      {Key? key,
      required this.isEmailSelected,
      this.onEmailTap,
      this.onPhoneTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
          color: AppColors.primary100,
          borderRadius: BorderRadius.circular(800.sp)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              flex: 5,
              child: MainButton(
                isActive: true,
                onTap: onEmailTap,
                borderRadius: 800.sp,
                title: AppTexts.email,
                color:
                    isEmailSelected ? AppColors.primary : AppColors.primary100,
                textColor:
                    isEmailSelected ? AppColors.white : AppColors.primary,
              )),
          Expanded(
              flex: 5,
              child: InkWell(
                onTap: onPhoneTap,
                child: MainButton(
                  isActive: true,
                  title: AppTexts.phoneNumber,
                  borderRadius: 800.sp,
                  color: !isEmailSelected
                      ? AppColors.primary
                      : AppColors.primary100,
                  textColor:
                      !isEmailSelected ? AppColors.white : AppColors.primary,
                ),
              )),
        ],
      ),
    );
  }
}
