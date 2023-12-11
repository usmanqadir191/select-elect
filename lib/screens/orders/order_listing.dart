import 'package:avatar_stack/avatar_stack.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/order_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class OrderListing extends StatelessWidget {
  final bool fromBusinessDrawer;

  const OrderListing({
    super.key,
    required this.fromBusinessDrawer,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderController>(builder: (orderController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(
          title: fromBusinessDrawer ? AppTexts.manageOrder : AppTexts.myOrders,
          centerTitle: false,
        ),
        body: Column(
          children: [
            orderController.globalOrderList == null
                ? const Center(child: CircularProgressIndicator.adaptive())
                : orderController.globalOrderList!.isEmpty
                    ? const Expanded(
                        child: Center(
                            child: NoDataFound(
                                title: "No Order Available", subTitle: "")),
                      )
                    : Expanded(
                        child: RefreshIndicator(
                          color: AppColors.primary,
                          onRefresh: () async {
                            Future.delayed(const Duration(seconds: 1), () {
                              orderController.getOrderListing(
                                  updatePage: false,
                                  userId: Get.find<UserController>()
                                      .userModel
                                      .value
                                      .id
                                      .toString());
                            });

                            return;
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: ListView.builder(
                              shrinkWrap: false,
                              controller:
                                  orderController.myOrderScrollController,
                              itemCount:
                                  orderController.globalOrderList?.length,
                              physics: const ScrollPhysics(),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(routeOrderDetails,
                                        arguments: fromBusinessDrawer);
                                    orderController.getOrderDetailRequest(
                                        orderController
                                                .globalOrderList?[index].id ??
                                            0);
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(bottom: 12.h),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 16.h, horizontal: 16.w),
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        border: Border.all(
                                            color: AppColors.generalTertiary)),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "${functionToFormatTheDate(orderController.globalOrderList?[index].createdBy ?? "", [
                                                    "M",
                                                    " ",
                                                    "dd",
                                                    ", ",
                                                    "yyyy",
                                                    "\n",
                                                    "hh",
                                                    ":",
                                                    "m",
                                                    " ",
                                                    "am",
                                                  ])}",
                                              style:
                                                  AppTextStyle.captionRegular,
                                            ),
                                            if (orderController
                                                    .globalOrderList![index]
                                                    .orderItems
                                                    ?.length ==
                                                1)
                                              Container(
                                                height: 40.h,
                                                width: 40.h,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    image: DecorationImage(
                                                        fit: BoxFit.cover,
                                                        image: NetworkImage(
                                                          addBaseUrlToImagePath(
                                                            "${orderController.globalOrderList![index].orderItems?[0].product?.medias?[0].mediaPath}",
                                                          ),
                                                        ))),
                                              )
                                            else
                                              SizedBox(
                                                width:
                                                    orderController
                                                                .globalOrderList![
                                                                    index]
                                                                .orderItems!
                                                                .length <
                                                            4
                                                        ? orderController
                                                                .globalOrderList![
                                                                    index]
                                                                .orderItems!
                                                                .length *
                                                            40
                                                        : Get.width / 2,
                                                child: AvatarStack(
                                                  height: 50,
                                                  infoWidgetBuilder: (val) {
                                                    return Container(
                                                      decoration: BoxDecoration(
                                                          color: AppColors
                                                              .secondary100,
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .white,
                                                              width: 2)),
                                                      child: Center(
                                                        child: Text(
                                                          "+${orderController.globalOrderList![index].orderItems!.length}",
                                                          style: AppTextStyle
                                                              .captionBold
                                                              .copyWith(
                                                                  color: AppColors
                                                                      .secondary500),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  avatars: orderController
                                                      .globalOrderList![index]
                                                      .orderItems!
                                                      .where((element) =>
                                                          element.product !=
                                                          null)
                                                      .map((e) => NetworkImage(
                                                          addBaseUrlToImagePath(
                                                              e.product != null
                                                                  ? e
                                                                      .product!
                                                                      .medias!
                                                                      .first
                                                                      .mediaPath!
                                                                  : "")))
                                                      .toList(),
                                                  // [
                                                  //   for (var n = 0; n < 10; n++)
                                                  //     NetworkImage(
                                                  //         'https://images.unsplash.com/photo-1517329782449-810562a4ec2f?q=80&w=2926&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D$n'),
                                                  // ],
                                                ),
                                              ),
                                          ],
                                        ),
                                        WidgetSpacer(
                                          height: 8.h,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "${AppTexts.order} #",
                                                  style: AppTextStyle
                                                      .captionRegular,
                                                ),
                                                Text(
                                                  "${orderController.globalOrderList?[index].inquiry?.orderId}",
                                                  style: AppTextStyle
                                                      .bodyNormalBold,
                                                )
                                              ],
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  AppTexts.items,
                                                  style: AppTextStyle
                                                      .captionRegular,
                                                ),
                                                Text(
                                                  "${orderController.globalOrderList?[index].totalItems}",
                                                  style: AppTextStyle
                                                      .bodyNormalBold,
                                                )
                                              ],
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  AppTexts.price,
                                                  style: AppTextStyle
                                                      .captionRegular,
                                                ),
                                                Text(
                                                  "${orderController.globalOrderList?[index].totalAmount}",
                                                  style: AppTextStyle
                                                      .bodyNormalBold,
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                        WidgetSpacer(
                                          height: 8.h,
                                        ),
                                        if (orderController
                                                    .globalOrderList?[index]
                                                    .inquiry !=
                                                null &&
                                            orderController
                                                    .globalOrderList?[index]
                                                    .inquiry!
                                                    .note !=
                                                null)
                                          Text(
                                            AppTexts.note,
                                            style: AppTextStyle.captionRegular,
                                          ),
                                        if (orderController
                                                    .globalOrderList?[index]
                                                    .inquiry !=
                                                null &&
                                            orderController
                                                    .globalOrderList?[index]
                                                    .inquiry!
                                                    .note !=
                                                null)
                                          Text(
                                            "${orderController.globalOrderList?[index].inquiry?.note}",
                                            style:
                                                AppTextStyle.bodyNormalRegular,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
          ],
        ),
      );
    });
  }
}
