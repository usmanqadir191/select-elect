import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonTextFieldNewWithLabel extends StatefulWidget {
  const CommonTextFieldNewWithLabel(
      {Key? key,
      this.labelText,
      required this.outerLabelText,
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
      this.onSaved,
      this.validator,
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
      this.showLabel = true,
      this.minLines,
      this.lineHeight,
      this.helperText,
      this.helperStyle,
      this.textInputAction,
      this.maxLength})
      : super(key: key);
  final String? labelText, helperText;
  final String outerLabelText;
  final String? initialText;
  final String? suffixSvg, prefixSvg;
  final Widget? prefixWidget;
  final String? hintText;
  final String? prefixText;
  final int? maxLines;
  final int? minLines;
  final bool? showLabel;
  final int? maxLength;
  final TextDirection? hintDirection;
  final TextStyle? textStyle, hintStyle, helperStyle;
  final List<TextInputFormatter>? inputFormatters;
  final bool? filled;
  final EdgeInsetsGeometry? contentPadding;
  final bool? readOnly, obscure, enabled, disableBorder, autoFocused, isDense, isRequired;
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
  final TextInputAction? textInputAction;

  @override
  State<CommonTextFieldNewWithLabel> createState() => _CommonTextFieldNewWithLabelState();
}

class _CommonTextFieldNewWithLabelState extends State<CommonTextFieldNewWithLabel> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.showLabel == true
            ? Row(
                children: [
                  Text(
                    widget.outerLabelText,
                    style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                  ),
                  widget.isRequired == true
                      ? Text(
                          "*",
                          style: AppTextStyle.bodySmallMedium.copyWith(
                            color: AppColors.secondary,
                          ),
                        )
                      : const SizedBox(),
                ],
              )
            : const SizedBox(),
        if (widget.showLabel == true)
          WidgetSpacer(
            height: 8.h,
          ),
        TextFormField(
          textDirection: widget.textDirection,
          maxLines: widget.obscure ?? false ? 1 : widget.maxLines ?? 1,
          enabled: widget.enabled,
          minLines: widget.obscure ?? false ? 1 : widget.minLines ?? 1,
          initialValue: widget.initialText,
          controller: widget.controller,
          maxLength: widget.maxLength,
          maxLengthEnforcement: MaxLengthEnforcement.none,
          style: widget.textStyle ?? AppTextStyle.bodyNormalRegular.copyWith(height: 1.6),
          obscureText: (widget.obscure ?? false) ? hidePassword : false,
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction,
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
            helperText: widget.helperText,
            helperStyle: AppTextStyle.captionRegular
                .copyWith(color: AppColors.generalOnDisabled, fontSize: 10.sp),
            focusedBorder: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
                  ),
            hintStyle: widget.hintStyle ??
                AppTextStyle.bodyNormalRegular
                    .copyWith(color: AppColors.generalPlaceHolder, fontSize: 12.sp),
            hintTextDirection: widget.hintDirection,

            contentPadding:
                widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            enabledBorder: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.generalTertiary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
                  ),
            border: widget.disableBorder == true
                ? OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(widget.borderRadius ?? 8.0)),
                    borderSide: BorderSide.none)
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.generalTertiary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
                  ),

            errorBorder: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
                    borderSide: const BorderSide(
                      color: AppColors.secondary,
                      width: 1,
                    ),
                  ),
            focusedErrorBorder: widget.disableBorder == true
                ? OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(widget.borderRadius ?? 8.0)),
                    borderSide: BorderSide.none)
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
                  ),
            // errorStyle: AppTextStyle.fieldErrorTextStyle,
            alignLabelWithHint: true,
            labelText: widget.labelText,
            hintText: widget.hintText,
            prefixIcon: widget.prefixWidget ??
                (widget.prefixSvg != null
                    ? CommonIconButton(
                        svg: widget.prefixSvg!,
                        onTap: widget.prefixOnTap ?? () {},
                        iconSize: widget.suffixWidth ?? 15.w,
                        showBorder: false,
                      )

                    // Padding(
                    //         padding: widget.prefixPadding ??
                    //             EdgeInsets.only(top: 0.h, bottom: 0.h, left: 0.w, right: 0.w),
                    //         child: GestureDetector(
                    //           onTap: widget.prefixOnTap,
                    //           child: SvgPicture.asset(
                    //             widget.prefixSvg!,
                    //             height: widget.prefixHeight != null ? widget.prefixHeight!.h : 16.h,
                    //             width: widget.prefixWidth != null ? widget.prefixWidth!.h : 16.h,
                    //             color: widget.prefixIconColor,
                    //             fit: BoxFit.scaleDown,
                    //           ),
                    //         ),
                    //       )
                    : null),
            prefixIconConstraints: BoxConstraints(minHeight: 13.h, minWidth: 35.w),
            suffixIconConstraints: BoxConstraints(minHeight: 13.h, minWidth: 35.w),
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
                      //splashRadius: 20.h,
                      icon: SvgPicture.asset(
                        hidePassword ? AppAssets.eyeCross : AppAssets.eye,
                        height: 15.h,
                        width: 15.h,
                        // color: AppColors.secondary,
                      ),
                    ),
                  )
                : widget.suffixSvg != null
                    ? CommonIconButton(
                        onTap: widget.suffixOnTap ?? () {},
                        svg: widget.suffixSvg!,
                        showBorder: false,
                        iconSize: widget.prefixWidth ?? 15.w,
                      )
                    // Padding(
                    //             padding: widget.suffixPadding ?? EdgeInsets.only(right: 8.w),
                    //             child:

                    // GestureDetector(
                    //   onTap: widget.suffixOnTap,
                    //   child: SvgPicture.asset(widget.suffixSvg!,
                    //       height: widget.suffixHeight != null
                    //           ? widget.suffixHeight!.h
                    //           : 16.h,
                    //       width: widget.suffixWidth != null
                    //           ? widget.suffixWidth!.h
                    //           : 16.w,
                    //       fit: BoxFit.scaleDown,
                    //       color: widget.suffixIconColor),
                    //   //  color: AppColors.background,
                    // ),
                    // )
                    : null,
          ),
          readOnly: widget.readOnly ?? false,
          onSaved: widget.onSaved,
          validator: widget.validator,
          onTap: widget.onTap,
          onFieldSubmitted: widget.onFieldSubmit,
        ),
      ],
    );
  }
}
