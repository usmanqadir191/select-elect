import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CustomStepper extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final Color? unselectedLineColor;
  final Color? selectedLineColor;
  final double? roundEdgesBorder;
  final double? lineHeight;

  const CustomStepper(
      {Key? key,
      required this.totalSteps,
      required this.currentStep,
      this.unselectedLineColor,
      this.selectedLineColor,
      this.roundEdgesBorder,
      this.lineHeight})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: lineHeight ?? 7.h,
          width: Get.width,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(roundEdgesBorder ?? 0.0),
              color: unselectedLineColor ?? AppColors.primary100),
        ),
        Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            child: AnimatedContainer(
              width: calculateSelectedStepsWidth(),
              duration: const Duration(milliseconds: 300),
              height: lineHeight ?? 7.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(roundEdgesBorder ?? 0.0),
                  color: selectedLineColor ?? AppColors.primary),
            ))
      ],
    );
  }

  calculateSelectedStepsWidth() {
    double singleStepWidth = Get.width / totalSteps;
    double selectedStepsWidth = singleStepWidth * currentStep;
    return selectedStepsWidth;
  }
}
