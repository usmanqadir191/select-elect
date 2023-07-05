import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/select_elect/home/component/ballot_result_expandable.dart';
import 'package:select_elect/screens/select_elect/home/component/ballow_result_text.dart';

class HomeBallotResult extends StatefulWidget {
  const HomeBallotResult({super.key});

  @override
  State<HomeBallotResult> createState() => _HomeBallotResultState();
}

class _HomeBallotResultState extends State<HomeBallotResult> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
        showBackButton: true,
        title: 'Arizona, 2020',
        centerTitle: false,
        actions: [
          SvgPicture.asset(
            AssetNames.compare,
          ),
          sizeW16sp
        ],
        // bottom:
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(color: AppColors.background, boxShadow: [
              BoxShadow(
                color: AppColors.primary700.withOpacity(0.04),
                blurRadius: 4,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              )
            ]),
            child: const IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  BallotResultText(text: AppTexts.incumbents),
                  VerticalDivider(
                    color: AppColors.generalTertiary,
                    thickness: 1,
                  ),
                  BallotResultText(text: AppTexts.candidates),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              children: [
                Expansiontile(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
