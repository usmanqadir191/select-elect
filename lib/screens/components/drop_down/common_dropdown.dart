import 'dart:developer';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonDropdownFormField extends StatefulWidget {
  final Widget? hintText;
  final String? label;
  final bool? isRequired;
  final Widget? dropdownIcon;
  final List<DropdownMenuItem> items;
  final String? Function(dynamic)? validator;
  final String? Function(dynamic)? onChanged;
  final String? Function(dynamic)? onSaved;
  final bool Function(DropdownMenuItem, dynamic)? onSearch;
  final dynamic value;
  final double? itemHeight, buttonHeight, dropdownMaxHeight;
  final Widget? selectedItemBuilder;
  final EdgeInsetsGeometry? padding, contentPadding;

  const CommonDropdownFormField({
    Key? key,
    this.hintText,
    required this.items,
    this.label,
    this.dropdownIcon,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.value,
    this.isRequired,
    this.itemHeight,
    this.padding,
    this.contentPadding,
    this.buttonHeight,
    this.selectedItemBuilder,
    this.dropdownMaxHeight = 250,
    this.onSearch,
  }) : super(key: key);

  @override
  State<CommonDropdownFormField> createState() =>
      _CommonDropdownFormFieldState();
}

class _CommonDropdownFormFieldState extends State<CommonDropdownFormField> {
  TextEditingController editingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (widget.label != null)
              Text(
                widget.label ?? "",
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
        ),
        if (widget.label != null)
          WidgetSpacer(
            height: 8.h,
          ),
        DropdownButtonFormField2(
          alignment: Alignment.centerLeft,
          scrollbarAlwaysShow: true,
          dropdownOverButton: false,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.primary,
              ),
              borderRadius: BorderRadius.circular(kBorderRadius8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.generalTertiary,
              ),
              borderRadius: BorderRadius.circular(kBorderRadius8),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(kBorderRadius8),
              borderSide: const BorderSide(
                color: AppColors.generalTertiary,
              ),
            ),
            isDense: true,
            fillColor: AppColors.background,
            filled: true,
            contentPadding: widget.contentPadding ??
                EdgeInsets.only(
                    top: 14.h, bottom: 14.h, right: 16.w, left: 0.w),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          isExpanded: true,
          hint: widget.hintText,
          icon: widget.dropdownIcon ?? SvgPicture.asset(AppAssets.caretDown),
          iconEnabledColor: AppColors.generalPrimary,
          itemHeight: widget.itemHeight ?? kMinInteractiveDimension,
          dropdownPadding: widget.padding ?? EdgeInsets.zero,
          buttonHeight: widget.buttonHeight,
          dropdownMaxHeight: widget.dropdownMaxHeight,
          dropdownDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ),
          selectedItemBuilder: widget.selectedItemBuilder != null
              ? (context) {
                  return [widget.selectedItemBuilder!];
                }
              : null,
          items: widget.items,
          dropdownScrollPadding: EdgeInsets.symmetric(vertical: 12.h),
          searchInnerWidgetHeight: 50,
          searchInnerWidget: Container(
            height: 50,
            padding: const EdgeInsets.only(
              top: 8,
              bottom: 4,
              right: 8,
              left: 8,
            ),
            child: TextFormField(
              expands: true,
              maxLines: null,
              controller: editingController,
              style: AppTextStyle.bodySmallRegular,
              decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 0,
                    vertical: 8.h,
                  ),
                  hintText: 'Search for an item...',
                  hintStyle: const TextStyle(
                    fontSize: 12,
                  ),
                  enabledBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: AppColors.generalPlaceHolder)),
                  focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.primary)),
                  border: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: AppColors.generalPlaceHolder))),
              cursorColor: AppColors.primary,
            ),
          ),
          searchMatchFn: (item, test) {
            log("search $test");
            return item.value
                .toString()
                .toLowerCase()
                .contains(test.toLowerCase());
          },
          //This to clear the search value when you close the menu
          onMenuStateChange: (isOpen) {
            if (!isOpen) {
              editingController.clear();
            }
          },
          validator: widget.validator,
          onChanged: widget.onChanged,
          onSaved: widget.onSaved,
          value: widget.value,
        ),
      ],
    );
  }
}
