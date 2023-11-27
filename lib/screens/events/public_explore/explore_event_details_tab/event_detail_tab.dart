import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/event_widgets/common_detail_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../components/expandable_general_text.dart';

class EventDetailTab extends StatelessWidget {
  const EventDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        const CommonEventDetailTile(svg: AppAssets.checkEmpty, title: "240 going"),
        CommonEventDetailTile(
          svg: AppAssets.marker,
          title: "Lawrence, Kansas",
          showArrow: true,
          onTap: () {},
        ),
        const CommonEventDetailTile(
            svg: AppAssets.clockSvg, title: "23 Oct at 12:00 PM – 4 Dec at 12:00 PM"),
        Text(
          AppTexts.about,
          style: AppTextStyle.headingH6,
        ),
        WidgetSpacer(
          height: 8.h,
        ),
        GeneralExpandableText(
          max:
              "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously"
                          .length <
                      150
                  ? 1
                  : 0.260,
          text:
              "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously " ??
                  "No data found",
          isExpanded: false,
          mainTextStyle: AppTextStyle.bodyNormalRegular,
          onTap: () {
            //homeController.updatePoliticianAboutSeeMore(true);
          },
          lessOnTap: () {
            //homeController.updatePoliticianAboutSeeMore(false);
          },
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        Text(
          AppTexts.hostedBy,
          style: AppTextStyle.headingH6,
        ),
        WidgetSpacer(
          height: 8.h,
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          decoration: BoxDecoration(
              color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
          child: Column(
            children: [
              ClipOval(
                child: CommonCacheNetworkLetter(
                  imgUrl: addBaseUrlToImagePath(""),
                  width: 100.h,
                  height: 100.h,
                  errorImg: splitFullNameToFirstAndLastName("Samra Shafie" ?? ""),
                  isPending: false,
                ),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                "Host Name",
                style: AppTextStyle.headingsH5,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              MainButton(
                title: AppTexts.follow,
                onTap: () {},
                isActive: true,
              )
            ],
          ),
        )
      ],
    );
  }
}
