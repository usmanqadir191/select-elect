// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField(
      {Key? key,
      this.labelText,
      this.initialText,
      this.prefixSvg,
      this.prefixPadding,
      this.prefixOnTap,
      this.prefixHeight,
      this.prefixWidth,
      this.suffixSvg,
      this.suffixPadding,
      this.suffixOnTap,
      this.suffixHeight,
      this.suffixWidth,
      this.hintText,
      this.prefixText,
      this.inputFormatters,
      required this.onSaved,
      required this.validator,
      this.onTap,
      this.readOnly,
      this.obscure,
      this.enabled,
      this.controller,
      this.autoValidateMode,
      this.onChanged,
      this.maxLines,
      this.disableBorder,
      this.fillColor,
      this.hintStyle,
      this.filled,
      this.textStyle,
      this.cursorColor,
      this.autoFocused,
      this.onFieldSubmit,
      this.prefixWidget,
      this.hintDirection,
      this.textDirection,
      this.focusNode,
      this.capitalization,
      this.inputType,
      this.isDense,
      this.isRequired,
      this.contentPadding,
      this.prefixIconColor,
      this.suffixIconColor,
      this.borderRadius,
      this.minLines,
      this.lineHeight})
      : super(key: key);
  final String? labelText;
  final String? initialText;
  final String? suffixSvg, prefixSvg;
  final Widget? prefixWidget;
  final String? hintText;
  final String? prefixText;
  final int? maxLines;
  final int? minLines;
  final TextDirection? hintDirection;
  final TextStyle? textStyle, hintStyle;
  final List<TextInputFormatter>? inputFormatters;
  final bool? filled;
  final EdgeInsetsGeometry? contentPadding;
  final bool? readOnly,
      obscure,
      enabled,
      disableBorder,
      autoFocused,
      isDense,
      isRequired;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved, onFieldSubmit;
  final VoidCallback? onTap;
  final VoidCallback? suffixOnTap, prefixOnTap;
  final EdgeInsets? suffixPadding, prefixPadding;
  final double? suffixHeight, suffixWidth, prefixHeight, prefixWidth;
  final TextEditingController? controller;
  final AutovalidateMode? autoValidateMode;
  final void Function(String? text)? onChanged;
  final Color? fillColor, cursorColor;
  final TextDirection? textDirection;
  final FocusNode? focusNode;
  final TextCapitalization? capitalization;
  final TextInputType? inputType;
  final Color? prefixIconColor, suffixIconColor;
  final double? borderRadius;
  final double? lineHeight;

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textDirection: widget.textDirection,
      maxLines: widget.obscure ?? false ? 1 : widget.maxLines ?? 1,
      enabled: widget.enabled,
      minLines: widget.obscure ?? false ? 1 : widget.minLines ?? 1,
      initialValue: widget.initialText,
      controller: widget.controller,
      // textDirection: TextDirection.rtl,
      style: widget.textStyle ??
          AppTextStyle.bodyNormalRegular.copyWith(height: 1.6),
      obscureText: (widget.obscure ?? false) ? hidePassword : false,
      onChanged: widget.onChanged,
      cursorColor: widget.cursorColor ?? AppColors.primary,
      autovalidateMode: widget.autoValidateMode,
      inputFormatters: widget.inputFormatters,
      autofocus: widget.autoFocused ?? false,
      focusNode: widget.focusNode,
      textCapitalization: widget.capitalization ?? TextCapitalization.sentences,
      keyboardType: widget.inputType,
      decoration: InputDecoration(
        isDense: widget.isDense ?? true,
        fillColor: widget.fillColor ?? AppColors.background,
        filled: widget.filled ?? true,
        focusedBorder: widget.disableBorder == true
            ? null
            : OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.generalBG,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? kBorderRadius8),
              ),
        hintStyle: widget.hintStyle ??
            AppTextStyle.bodyNormalRegular
                .copyWith(color: AppColors.generalPlaceHolder, fontSize: 14.sp),
        hintTextDirection: widget.hintDirection,
        contentPadding: widget.contentPadding ??
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        enabledBorder: widget.disableBorder == true
            ? null
            : OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.generalBG,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? kBorderRadius8),
              ),
        border: widget.disableBorder == true
            ? null
            : OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.generalBG,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? kBorderRadius8),
              ),
        errorBorder: widget.disableBorder == true
            ? null
            : OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.generalBG,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? kBorderRadius8),
              ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
        ),
        alignLabelWithHint: true,
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixWidget ??
            (widget.prefixSvg != null
                ? Padding(
                    padding: widget.prefixPadding ??
                        EdgeInsets.only(
                          top: 0.h,
                          bottom: 0.h,
                          left: 0.w,
                        ),
                    child: IconButton(
                      onPressed: widget.prefixOnTap,
                      splashRadius: 20.h,
                      icon: SvgPicture.asset(
                        widget.prefixSvg!,
                        color: widget.prefixIconColor,
                      ),
                    ),
                  )
                : null),
        suffixIconConstraints: BoxConstraints(minHeight: 20.h, minWidth: 20.w),
        suffixIcon: widget.obscure ?? false
            ? Padding(
                padding: EdgeInsets.only(right: 4.w),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      if (hidePassword) {
                        hidePassword = false;
                      } else {
                        hidePassword = true;
                      }
                    });
                  },
                  icon: SvgPicture.asset(
                    hidePassword ? AppAssets.eyeCross : AppAssets.eye,
                  ),
                ),
              )
            : widget.suffixSvg != null
                ? Padding(
                    padding:
                        widget.suffixPadding ?? EdgeInsets.only(right: 4.w),
                    child: IconButton(
                      onPressed: widget.suffixOnTap,
                      icon: SvgPicture.asset(
                        widget.suffixSvg!,
                        color: widget.suffixIconColor,
                      ),
                      color: AppColors.background,
                    ),
                  )
                : null,
      ),
      readOnly: widget.readOnly ?? false,
      onSaved: widget.onSaved,
      validator: widget.validator,
      onTap: widget.onTap,
      onFieldSubmitted: widget.onFieldSubmit,
    );
  }
}
