import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
        showBackButton: true,
        centerTitle: false,
        actions: [
          SvgPicture.asset(
            AppAssets.search,
          ),
          WidgetSpacer(
            width: 4.w,
          ),
          CommonPopUpMenuButton(
            items: const [
              [AppTexts.share, AppAssets.share1],
              [AppTexts.copyLink, AppAssets.copyLinkWhite],
              [AppTexts.hideProduct, AppAssets.eyeCross],
              [AppTexts.deleteProduct, AppAssets.delete]
            ],
            onSelected: (value) async {
              if (value == 0) {
              } else if (value == 1) {
              } else if (value == 2) {
                if (kDebugMode) {
                  //Get.toNamed(routeEditPoliticianProfile);
                }
              }
            },
          ),
          WidgetSpacer(
            width: 8.w,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            PostMediaWidget(
              height: 200.h,
              borderRadious: 0,
              counterAlignment: Alignment.bottomCenter,
              postMedia: [
                PostMedia(
                  mediaType: MediaTypeEnum.image.name,
                  mediaPath:
                      "https://printservices.cornell.edu/sites/printservices/files/docs/featured-products.gif",
                ),
                PostMedia(
                    mediaType: MediaTypeEnum.image.name,
                    mediaPath:
                        "https://aecharleston.com/wp-content/uploads/2015/02/PrintingServices.jpg"),
                PostMedia(
                    mediaPath:
                        "https://printservices.cornell.edu/sites/printservices/files/docs/featured-products.gif"),
                PostMedia(
                    mediaType: MediaTypeEnum.image.name,
                    mediaPath:
                        "https://aecharleston.com/wp-content/uploads/2015/02/PrintingServices.jpg"),
              ],
              currentMedia: 1,
              mediaOnTap: () {
                ///TODO of product media on tap
              },
              onPageChanged: (int page) {
                ///TODO of product image's page onChanged
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: MainButton(
                      title: AppTexts.editProduct,
                      isActive: true,
                      onTap: () {
                        ///TODO of edit product
                      },
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: SizedBox(
                          height: 35.h,
                          child: MainButton(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 4.h),
                            borderRadius: kBorderRadius400,
                            title: AppTexts.topProduct,
                            color: AppColors.secondary500,
                            isActive: true,
                            onTap: () {
                              ///TODO of edit product
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Text(
                      "American Hand Flag",
                      style: AppTextStyle.headingsH5,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "\$10/",
                        style: AppTextStyle.headingH6,
                      ),
                      Text(
                        "100 pcs",
                        style: AppTextStyle.bodyNormalRegular,
                      )
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppTexts.category,
                          style: AppTextStyle.bodyNormalRegular,
                        ),
                        Text(
                          "Banner",
                          style: AppTextStyle.bodyNormalRegular,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppTexts.subCategory,
                          style: AppTextStyle.bodyNormalRegular,
                        ),
                        Text(
                          "Flags",
                          style: AppTextStyle.bodyNormalRegular,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: GeneralExpandableText(
                        max: "Contrary to popular belief, Lorem Ipsum is not simply random text. "
                                        "It has roots in a piece of classical Latin literature from 45 BC, "
                                        "making it over 2000 years old. Richard McClintock, a Latin professor"
                                        " at Hampden-Sydney College in Virginia, looked up one of the more obscure"
                                        " Latin words, consectetur, from a Lorem Ipsum passage, and going through "
                                        "the cites of the word in classical literature, discovered the undoubtable"
                                        " source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus "
                                        "Bonorum et Malorum (The Extremes of Good and Evil) by Cicero, written in 45 BC. "
                                        "This book is a treatise on the theory of ethics, very popular during the Renaissance."
                                        " The first line of Lorem Ipsum, Lorem ipsum dolor sit amet.., comes from a line in "
                                        "section 1.10.32. The standard chunk of Lorem Ipsum used since the 1500s is reproduced "
                                        "below for those interested. Sections 1.10.32 and 1.10.33 from de Finibus Bonorum "
                                        "et Malorum by Cicero are also reproduced in their exact original form, accompanied "
                                        "by English versions from the 1914 translation by H. Rackham."
                                    .length >
                                250
                            ? 0.24
                            : 1,
                        mainTextStyle: AppTextStyle.bodyNormalRegular,
                        seeTextStyle: AppTextStyle.bodyNormalBold.copyWith(color: AppColors.statesError500),
                        isExpanded: true,
                        onTap: () {
                          ///TODO of see more on product details
                        },
                        lessOnTap: () {
                          ///TODO of see less on product details
                        },
                        text: "Contrary to popular belief, Lorem Ipsum is not simply random text. "
                            "It has roots in a piece of classical Latin literature from 45 BC, "
                            "making it over 2000 years old. Richard McClintock, a Latin professor"
                            " at Hampden-Sydney College in Virginia, looked up one of the more obscure"
                            " Latin words, consectetur, from a Lorem Ipsum passage, and going through "
                            "the cites of the word in classical literature, discovered the undoubtable"
                            " source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus "
                            "Bonorum et Malorum (The Extremes of Good and Evil) by Cicero, written in 45 BC. "
                            "This book is a treatise on the theory of ethics, very popular during the Renaissance."
                            " The first line of Lorem Ipsum, Lorem ipsum dolor sit amet.., comes from a line in "
                            "section 1.10.32. The standard chunk of Lorem Ipsum used since the 1500s is reproduced "
                            "below for those interested. Sections 1.10.32 and 1.10.33 from de Finibus Bonorum "
                            "et Malorum by Cicero are also reproduced in their exact original form, accompanied "
                            "by English versions from the 1914 translation by H. Rackham."),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
