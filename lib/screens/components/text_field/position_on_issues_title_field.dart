import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PositionOnIssuesTitleField extends StatefulWidget {
  final String? labelText;
  final String outerLabelText;
  final String? initialText;
  final String? suffixSvg, prefixSvg;
  final Widget? prefixWidget;
  final String? hintText;
  final String? prefixText;
  final int? maxLines;
  final int? minLines;
  final bool? showLabel;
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
  final dynamic onItemSubmitted;
  final VoidCallback? onTap;
  final VoidCallback? suffixOnTap, prefixOnTap;
  final EdgeInsets? suffixPadding, prefixPadding;
  final double? suffixHeight, suffixWidth, prefixHeight, prefixWidth;
  final TextEditingController? controller;
  final AutovalidateMode? autoValidateMode;
  void Function(String? text)? onChanged;
  final Color? fillColor, cursorColor;
  final TextDirection? textDirection;
  final FocusNode? focusNode;
  final TextCapitalization? capitalization;
  final TextInputType? inputType;
  final Color? prefixIconColor, suffixIconColor;
  final double? borderRadius;
  final double? lineHeight;
  final TextInputAction? textInputAction;

  PositionOnIssuesTitleField(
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
      this.showLabel = true,
      this.minLines,
      this.lineHeight,
      this.textInputAction,
      required this.onItemSubmitted})
      : super(key: key);

  @override
  PositionOnIssuesTitleFieldState createState() =>
      PositionOnIssuesTitleFieldState();
}

class PositionOnIssuesTitleFieldState
    extends State<PositionOnIssuesTitleField> {
  late AutoCompleteTextField<PositionOnIssueLocal> textField;
  GlobalKey<AutoCompleteTextFieldState<PositionOnIssueLocal>> key = GlobalKey();
  String selectedValue = "";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        widget.showLabel == true
            ? Row(
                children: [
                  Text(
                    widget.outerLabelText,
                    style:
                        AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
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
        textField = AutoCompleteTextField<PositionOnIssueLocal>(
          key: key,
          controller: widget.controller,
          decoration: InputDecoration(
            isDense: widget.isDense ?? true,
            fillColor: widget.fillColor ?? AppColors.background,
            filled: widget.filled ?? true,
            focusedBorder: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(
                        widget.borderRadius ?? kBorderRadius8),
                  ),
            hintStyle: widget.hintStyle ??
                AppTextStyle.bodyNormalRegular.copyWith(
                    color: AppColors.generalPlaceHolder, fontSize: 14.sp),
            hintTextDirection: widget.hintDirection,
            contentPadding: widget.contentPadding ??
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            enabledBorder: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.generalTertiary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(
                        widget.borderRadius ?? kBorderRadius8),
                  ),
            border: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.generalTertiary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(
                        widget.borderRadius ?? kBorderRadius8),
                  ),

            errorBorder: widget.disableBorder == true
                ? null
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        widget.borderRadius ?? kBorderRadius8),
                    borderSide: const BorderSide(
                      color: AppColors.secondary,
                      width: 1,
                    ),
                  ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1,
              ),
              borderRadius:
                  BorderRadius.circular(widget.borderRadius ?? kBorderRadius8),
            ),
            // errorStyle: AppTextStyle.fieldErrorTextStyle,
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
                            height: widget.prefixHeight != null
                                ? widget.prefixHeight!.h
                                : 24.h,
                            width: widget.prefixWidth != null
                                ? widget.prefixWidth!.h
                                : 24.h,
                            color: widget.prefixIconColor,
                          ),
                        ),
                      )
                    : null),
            suffixIconConstraints:
                BoxConstraints(minHeight: 20.h, minWidth: 20.w),
            suffixIcon: widget.suffixSvg != null
                ? Padding(
                    padding:
                        widget.suffixPadding ?? EdgeInsets.only(right: 4.w),
                    child: IconButton(
                      onPressed: widget.suffixOnTap,
                      //  splashRadius: 20.h,
                      //  splashRadius: 20.h,
                      icon: SvgPicture.asset(widget.suffixSvg!,
                          height: widget.suffixHeight != null
                              ? widget.suffixHeight!.h
                              : 20.h,
                          width: widget.suffixWidth != null
                              ? widget.suffixWidth!.h
                              : 20.w,
                          color: widget.suffixIconColor),
                      color: AppColors.background,
                    ),
                  )
                : null,
          ),
          suggestions: Get.find<CommonApiController>().relatedIssues,
          clearOnSubmit: false,
          itemFilter: (item, query) {
            return item.title!.toLowerCase().contains(query.toLowerCase());
          },
          itemSorter: (a, b) {
            return a.title!.compareTo(b.title!);
          },
          itemSubmitted: (item) {
            setState(() {
              selectedValue = item.title!;
              textField.textField?.controller?.text = item.title!;
              widget.onItemSubmitted(item);
              print(item);
            });
          },
          itemBuilder: (context, item) {
            return ListTile(
              title: Text(item.title!),
            );
          },
          textChanged: widget.onChanged,
          textSubmitted: widget.onFieldSubmit,
        ),
      ],
    );
  }
}
