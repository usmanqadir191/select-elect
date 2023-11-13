import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/product_components/common_detail_item.dart';
import 'package:select_elect/screens/components/product_components/common_order_detail_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class OrderDetails extends StatelessWidget {
  final bool fromBusinessDrawer;
  const OrderDetails({super.key, required this.fromBusinessDrawer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.orderDetails,
              style: AppTextStyle.headingH6,
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            const CommonOrderDetailTile(
                heading: AppTexts.placedOn, text: "Feb 14, 2023 · 03:12 PM"),
            const CommonOrderDetailTile(heading: "${AppTexts.order} #", text: "2"),
            const CommonOrderDetailTile(heading: AppTexts.totalItem, text: "44"),
            const CommonOrderDetailTile(heading: AppTexts.price, text: "\$124"),
            const CommonOrderDetailTile(
                heading: AppTexts.note,
                showDivider: false,
                text:
                    "I would like to know what is in your stock and do you accept cheques? I am currently in the New Jersey and might drop by at the shop"),
            WidgetSpacer(
              height: 12.h,
            ),
            if (fromBusinessDrawer)
              Text(
                AppTexts.customerDetails,
                style: AppTextStyle.headingH6,
              ),
            if (fromBusinessDrawer)
              WidgetSpacer(
                height: 12.h,
              ),
            if (fromBusinessDrawer)
              const CommonOrderDetailTile(heading: AppTexts.name, text: "Cory Skinner"),
            if (fromBusinessDrawer)
              CommonOrderDetailTile(
                heading: AppTexts.email,
                text: "coryskinner@gmail.com",
                showArrow: true,
                onTap: () {},
              ),
            if (fromBusinessDrawer)
              CommonOrderDetailTile(
                heading: AppTexts.phoneNo,
                text: "+12345672",
                showArrow: true,
                showDivider: false,
                onTap: () {},
              ),
            WidgetSpacer(
              height: 12.h,
            ),
            Text(
              AppTexts.items,
              style: AppTextStyle.headingH6,
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return const CommonDetailItem(
                    imgUrl: "", qty: "2", heading: "American Flag", price: "23");
              },
            ),
            WidgetSpacer(
              height: 48.h,
            ),
          ],
        ),
      ),
    );
  }
}
