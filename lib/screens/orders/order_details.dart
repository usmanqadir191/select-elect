import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/order_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/product_components/common_detail_item.dart';
import 'package:select_elect/screens/components/product_components/common_order_detail_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class OrderDetails extends StatelessWidget {
  final bool fromBusinessDrawer;

  const OrderDetails({super.key, required this.fromBusinessDrawer});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderController>(builder: (orderController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: orderController.orderDetail == null
              ? const Center(child: CircularProgressIndicator.adaptive())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.orderDetails,
                      style: AppTextStyle.headingH6,
                    ),
                    WidgetSpacer(
                      height: 12.h,
                    ),
                    CommonOrderDetailTile(
                        heading: AppTexts.placedOn,
                        text:
                            "${functionToFormatTheDate(orderController.orderDetail!.createdBy ?? "", [
                              "M",
                              " ",
                              "dd",
                              ", ",
                              "yyyy",
                              " · ",
                              "hh",
                              ":",
                              "m",
                              " ",
                              "am",
                            ])}"),
                    CommonOrderDetailTile(
                        heading: "${AppTexts.order} #",
                        text:
                            "${orderController.orderDetail?.inquiry?.orderId}"),
                    CommonOrderDetailTile(
                        heading: AppTexts.totalItem,
                        text: "${orderController.orderDetail?.totalItems}"),
                    CommonOrderDetailTile(
                        heading: AppTexts.price,
                        text: "${orderController.orderDetail?.totalAmount}"),
                    if (orderController.orderDetail?.inquiry != null &&
                        orderController.orderDetail?.inquiry!.note != null)
                      CommonOrderDetailTile(
                          heading: AppTexts.note,
                          showDivider: false,
                          text:
                              "${orderController.orderDetail?.inquiry?.note}"),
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
                      CommonOrderDetailTile(
                          heading: AppTexts.name,
                          text:
                              "${orderController.orderDetail?.user?.firstName} ${orderController.orderDetail?.user?.lastName}"),
                    if (fromBusinessDrawer)
                      orderController.orderDetail?.user?.email != null &&
                              orderController
                                  .orderDetail!.user!.email!.isNotEmpty
                          ? CommonOrderDetailTile(
                              heading: AppTexts.email,
                              text:
                                  "${orderController.orderDetail?.user?.email}",
                              showArrow: true,
                              onTap: () async {
                                await sendEmail(
                                    "${orderController.orderDetail?.user?.email}",
                                    "",
                                    "");
                              },
                            )
                          : const SizedBox(),
                    if (fromBusinessDrawer)
                      orderController.orderDetail?.user?.phoneNumber != null &&
                              orderController
                                  .orderDetail!.user!.phoneNumber!.isNotEmpty
                          ? CommonOrderDetailTile(
                              heading: AppTexts.phoneNo,
                              text:
                                  "${orderController.orderDetail?.user?.phoneNumber}",
                              showArrow: true,
                              showDivider: false,
                              onTap: () async {
                                await launchCaller(
                                    "${orderController.orderDetail?.user?.phoneNumber}");
                              },
                            )
                          : const SizedBox(),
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
                      itemCount:
                          orderController.orderDetail?.orderItems?.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return CommonDetailItem(
                            imgUrl:
                                "${orderController.orderDetail?.orderItems?[index].product?.medias?.first.mediaPath}",
                            qty:
                                "${orderController.orderDetail?.orderItems?[index].quantity}",
                            heading: orderController
                                    .orderDetail
                                    ?.orderItems?[index]
                                    .product
                                    ?.productTitle ??
                                "Product not available",
                            price:
                                "${orderController.orderDetail?.orderItems?[index].price}");
                      },
                    ),
                    WidgetSpacer(
                      height: 48.h,
                    ),
                  ],
                ),
        ),
      );
    });
  }
}
