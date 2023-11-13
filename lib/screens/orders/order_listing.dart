import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class OrderListing extends StatelessWidget {
  final bool fromBusinessDrawer;
  const OrderListing({
    super.key,
    required this.fromBusinessDrawer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(
        title: fromBusinessDrawer ? AppTexts.manageOrder : AppTexts.myOrders,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Get.toNamed(routeOrderDetails, arguments: fromBusinessDrawer);
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.generalTertiary)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Feb 14, 2023 03:12 PM",
                              style: AppTextStyle.captionRegular,
                            ),
                            SizedBox(
                              width: 200.w,
                              child: AvatarStack(
                                height: 50,
                                infoWidgetBuilder: (val) {
                                  return Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.secondary100,
                                        shape: BoxShape.circle,
                                        border:
                                            Border.all(color: AppColors.white, width: 2)),
                                    child: Center(
                                      child: Text(
                                        "+${val.toString()}",
                                        style: AppTextStyle.captionBold
                                            .copyWith(color: AppColors.secondary500),
                                      ),
                                    ),
                                  );
                                },
                                avatars: [
                                  for (var n = 0; n < 10; n++)
                                    NetworkImage(
                                        'https://images.unsplash.com/photo-1517329782449-810562a4ec2f?q=80&w=2926&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D$n'),
                                ],
                              ),
                            ),
                          ],
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${AppTexts.order} #",
                                  style: AppTextStyle.captionRegular,
                                ),
                                Text(
                                  "3",
                                  style: AppTextStyle.bodyNormalBold,
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppTexts.items,
                                  style: AppTextStyle.captionRegular,
                                ),
                                Text(
                                  "76",
                                  style: AppTextStyle.bodyNormalBold,
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppTexts.price,
                                  style: AppTextStyle.captionRegular,
                                ),
                                Text(
                                  "\$323",
                                  style: AppTextStyle.bodyNormalBold,
                                )
                              ],
                            ),
                          ],
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                        Text(
                          AppTexts.note,
                          style: AppTextStyle.captionRegular,
                        ),
                        Text(
                          "I would like to know what is in your stock and do you accept cheques? I am currently in the New Jersey and might drop by at the shop",
                          style: AppTextStyle.bodyNormalRegular,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
