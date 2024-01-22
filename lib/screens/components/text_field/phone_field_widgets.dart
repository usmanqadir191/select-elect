import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class PhoneFieldWidgets {
  ///phone field decoration
  ///
  static InputDecoration phoneFieldInputDecoration({
    double? borderRadius,
    bool? disableBorder,
    EdgeInsetsGeometry? contentPadding,
    Function()? suffixOnTap,
    bool? filled,
    String? suffixSvg,
    Color? suffixColor,
    Color? fillColor,
  }) {
    return InputDecoration(
      suffixIcon: suffixSvg != null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: CommonIconButton(
                    onTap: suffixOnTap ?? () {},
                    svg: suffixSvg,
                    showBorder: false,
                  ),
                ),
              ],
            )
          : null,
      filled: filled,
      fillColor: fillColor,
      isDense: true,
      contentPadding: contentPadding ?? EdgeInsets.symmetric(vertical: 0, horizontal: 16.w),
      enabledBorder: disableBorder == true
          ? null
          : OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.generalTertiary,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
            ),
      border: disableBorder == true
          ? null
          : OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.generalTertiary,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
            ),
      errorBorder: disableBorder == true
          ? null
          : OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
              borderSide: const BorderSide(
                color: AppColors.secondary,
                width: 1,
              ),
            ),
      focusedBorder: disableBorder == true
          ? null
          : OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1,
              ),
            ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
      ),
    );
  }

  ///phone field label
  ///
  static Widget phoneFieldLabel({String? labelText, isRequired = false}) {
    return Row(
      children: [
        Text(
          labelText ?? AppTexts.phoneNumber,
          style: AppTextStyle.bodySmallMedium,
        ),
        isRequired == true
            ? Text(
                "*",
                style: AppTextStyle.bodySmallMedium.copyWith(
                  color: AppColors.secondary,
                ),
              )
            : const SizedBox(),
      ],
    );
  }

  ///phoneField picker dialog style
  ///
  static PickerDialogStyle phoneFieldPickerDialogStyle() {
    return PickerDialogStyle(
      backgroundColor: AppColors.background,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      listTilePadding: EdgeInsets.zero,
      listTileDivider: const Divider(
        height: 0,
        thickness: 1,
        color: AppColors.generalDisabled,
      ),
      searchFieldInputDecoration: InputDecoration(
          hintText: AppTexts.searchByCountryName,
          contentPadding: EdgeInsets.only(top: 16.h),
          prefixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgDisplayComponent(
                iconPath: AppAssets.search,
                height: 20.02.h,
                width: 20.02.w,
                boxFit: BoxFit.fitHeight,
              ),
            ],
          ),
          focusColor: AppColors.primary,
          focusedBorder:
              const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary))),
    );
  }

  ///phone field picker dialog box decoration
  ///
  static BoxDecoration phoneFieldBoxDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(kBorderRadius8),
    );
  }
}
