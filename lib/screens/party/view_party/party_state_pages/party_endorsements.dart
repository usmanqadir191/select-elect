import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/filter_chip/common_filter_chip.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';
import 'package:select_elect/utils/extra_function.dart';

class PartyEndorsement extends StatelessWidget {
  final bool? isPrivateView;
  final String? title;

  const PartyEndorsement({super.key, this.isPrivateView = false, this.title});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 12.h),
            height: 30.h,
            child: ListView.builder(
              itemCount: filters.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Material(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(5.r),
                  child: InkWell(
                    customBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                    onTap: () {
                      Get.find<PartyController>()
                          .updateSelectedIndexOnEndorse(index);
                      // filter = bookingsFilter[index];
                      // if (filter.isEmpty || filter == "All") {
                      //   foundList = bookingController.bookingListing;
                      // } else {
                      //   foundList = bookingController.bookingListing.where((booking) => booking.statusName!.toLowerCase().contains(filter.toLowerCase())).toList();
                      // }
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 8.h),
                      child: CommonFilterChip(
                        text: filters[index],
                        bgColor: Get.find<PartyController>()
                                    .partyEndorsementIndex
                                    .value ==
                                index
                            ? AppColors.primary
                            : AppColors.white,
                        textColor: Get.find<PartyController>()
                                    .partyEndorsementIndex
                                    .value ==
                                index
                            ? AppColors.white
                            : AppColors.generalPrimary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (isPrivateView!)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Text(
                    "100 ${title ?? AppTexts.endorsements}",
                    style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                  ),
                ),
              ],
            ),
          WidgetSpacer(
            height: 16.h,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 7,
              shrinkWrap: false,
              physics: const ScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 16.h),
                    child: const EndorsementTile());
              },
            ),
          ),
        ],
      );
    });
  }
}
