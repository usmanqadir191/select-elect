import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';

import 'package:select_elect/utils/extra_function.dart';

class Expansiontile extends StatefulWidget {
  @override
  State<Expansiontile> createState() => _ExpansiontileState();
}

class _ExpansiontileState extends State<Expansiontile> {
  bool ishow = false;
  int? selectIndex;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.builder(
          itemCount: resultList.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectIndex = index;

                      if (index == selectIndex) {
                        resultList[index].isOpen = !ishow;
                      }
                      log(resultList[index].isOpen.toString());
                    });
                  },
                  child: Container(
                    decoration: const BoxDecoration(
                        color: AppColors.generalBG,
                        border: Border.symmetric(
                            horizontal: BorderSide(
                                color: AppColors.generalTertiary, width: 1))),
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          resultList[index].heading,
                          style: AppTextStyle.bodyNormalBold
                              .copyWith(fontSize: 16.sp),
                        ),
                        SvgPicture.asset(ishow == true && selectIndex == index
                            ? AssetNames.angleUp
                            : AssetNames.angleDown)
                      ],
                    ),
                  ),
                ),
                resultList[index].isOpen == true
                    ? GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                        itemCount: resultList[index].image.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, cindex) {
                          return Container(
                            width: 167.w,
                            height: 220.w,
                            // margin: EdgeInsets.symmetric(
                            //     horizontal: 16.w, vertical: 12.h),
                            // padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(kBorderRadius8),
                                border: Border.all(
                                    color: AppColors.primary700, width: 2)),
                            child: Image.asset(
                              resultList[index].image[cindex],
                              width: 167.w,
                              height: 220.w,
                              fit: BoxFit.cover,
                            ),
                          );
                        })
                    : const SizedBox()
              ],
            );
          },
        ),
      ],
    );
  }
}
