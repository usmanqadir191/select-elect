import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_cart.dart';
import 'package:select_elect/screens/business/products/product_search/product_catgory_search.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/job_components/job_filter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/product_components/common_product_card.dart';
import 'package:select_elect/screens/components/shimmer/product_listing_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/util.dart';

class ProductsSearch extends StatelessWidget {
  const ProductsSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(builder: (cartController) {
      return GetBuilder<VendorController>(builder: (vendorController) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: customAppBar(
              onLeadingTap: () {
                Get.back();
                vendorController.clearProductSearchLocalData();
              },
              titleWidget: CommonTextFieldNewWithLabel(
                outerLabelText: "",
                hintText: AppTexts.searchProduct,
                controller: vendorController.productSearchText,
                showLabel: false,
                disableBorder: true,
                prefixSvg: AppAssets.search,
                isDense: true,
                prefixHeight: 10,
                onFieldSubmit: (value) async {
                  await vendorController.searchFromProducts();
                },
                suffixSvg:
                    vendorController.productSearchText.text.isNotEmpty ? AppAssets.cross : null,
                suffixOnTap: () {
                  vendorController.productSearchText.clear();
                  vendorController.localProductSearch.value.productName = null;
                  vendorController.update();
                },
                autoFocused: false,
                prefixWidth: 10,
                contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                fillColor: AppColors.generalBG1,
                onSaved: (value) {},
                validator: (value) {
                  return null;
                },
                onChanged: (values) {
                  vendorController.productSearchText.text = values ?? "";
                  vendorController.localProductSearch.value.productName = values ?? "";
                  vendorController.update();
                  if (vendorController.productSearchText.text.length > 2) {
                    vendorController.searchFromProducts();
                  }
                },
              ),
              actions: [
                WidgetSpacer(
                  width: 16.w,
                )
              ]),
          body: Column(
            children: [
              WidgetSpacer(
                height: 10.h,
              ),
              SizedBox(
                  height: 28.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    children: [
                      if (vendorController.localProductSearch.value.categoryName != null ||
                          vendorController.localProductSearch.value.subCategoryName != null)
                        JobFilterFilled(
                            text:
                                "${vendorController.localProductSearch.value.categoryName ?? ""} ${vendorController.localProductSearch.value.categoryName != null && vendorController.localProductSearch.value.categoryName!.isNotEmpty && vendorController.localProductSearch.value.subCategoryName != null && vendorController.localProductSearch.value.subCategoryName!.isNotEmpty ? "," : ""} ${vendorController.localProductSearch.value.subCategoryName ?? ""}",
                            onTap: () {
                              vendorController.localProductSearch.value.categoryName = null;
                              vendorController.localProductSearch.value.subCategoryName = null;
                              vendorController.localProductSearch.value.categoryId = null;
                              vendorController.localProductSearch.value.subCategoryId = null;
                              vendorController.globalSearchProductList!.clear();
                              vendorController.update();
                              vendorController.searchFromProducts();
                              vendorController.update();
                            })
                      else
                        JobFilter(
                            text: AppTexts.category,
                            onTap: () {
                              Util.jobLocationFilter(SafeArea(child: ProductCategorySearch()));
                            }),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      if (vendorController.localProductSearch.value.maxPrice != null ||
                          vendorController.localProductSearch.value.minPrice != null)
                        JobFilterFilled(
                            text:
                                "${"${vendorController.localProductSearch.value.minPrice != null ? "\$" : ""}${vendorController.localProductSearch.value.minPrice ?? ""}"} ${vendorController.localProductSearch.value.minPrice != null && vendorController.localProductSearch.value.minPrice!.isNotEmpty && vendorController.localProductSearch.value.maxPrice != null && vendorController.localProductSearch.value.maxPrice!.isNotEmpty ? "," : ""} ${"${vendorController.localProductSearch.value.maxPrice != null ? "\$" : ""}${vendorController.localProductSearch.value.maxPrice ?? ""}"}",
                            onTap: () {
                              vendorController.localProductSearch.value.maxPrice = null;
                              vendorController.localProductSearch.value.minPrice = null;
                              vendorController.globalSearchProductList!.clear();
                              vendorController.update();
                              vendorController.searchFromProducts();
                              vendorController.update();
                            })
                      else
                        JobFilter(
                            text: AppTexts.price,
                            onTap: () {
                              Util().productPriceFilter();
                            }),
                    ],
                  )),
              WidgetSpacer(
                height: 16.h,
              ),
              // ProductListingShimmer(),

              if (vendorController.checkIfAnyProductSearchSelected() == true)
                vendorController.globalSearchProductList == null
                    ? const ProductListingShimmer(
                        length: 4,
                      )
                    : vendorController.globalSearchProductList!.isEmpty
                        ? const Expanded(
                            child: NoDataFound(
                                title: AppTexts.noProductFound,
                                subTitle: AppTexts.weCannotFindForYouSearchTerm),
                          )
                        : Expanded(
                            child: GridView.builder(
                                itemCount: vendorController.globalSearchProductList?.length ?? 0,
                                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 220.w,
                                    mainAxisExtent: 288.h,
                                    mainAxisSpacing: 12.h,
                                    crossAxisSpacing: 12.w),
                                physics: const ScrollPhysics(),
                                shrinkWrap: true,
                                controller: vendorController.myProductSearchController,
                                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 70.h),
                                itemBuilder: (context, index) {
                                  return CommonProductCard(
                                    isPrivate: vendorController
                                                .globalSearchProductList![index].createdBy ==
                                            Get.find<UserController>().userModel.value.id
                                        ? true
                                        : false,
                                    isAddToCart: cartController.checkIfProductExistInCart(
                                        vendorController.globalSearchProductList![index].id
                                            .toString()),
                                    name: vendorController
                                            .globalSearchProductList?[index].productTitle ??
                                        "",
                                    imageUrl: vendorController
                                            .globalSearchProductList?[index].medias?[0].mediaPath ??
                                        "",
                                    price:
                                        "${vendorController.globalSearchProductList?[index].price}",
                                    errorImage: '',
                                    quantity: cartController.giveProductQuantityFromCart(
                                        vendorController.globalSearchProductList?[index].id
                                                .toString() ??
                                            "0"),
                                    plusOnTap: () {
                                      cartController.productIncrement(
                                        vendorController.globalSearchProductList?[index].id
                                                .toString() ??
                                            "0",
                                      );
                                    },
                                    minusOnTap: () {
                                      cartController.productDecrement(
                                          vendorController.globalSearchProductList?[index].id
                                                  .toString() ??
                                              "0",
                                          false);
                                    },
                                    onTap: () {
                                      Get.toNamed(routeProductDetail,
                                          arguments: vendorController
                                                      .globalSearchProductList?[index].createdBy ==
                                                  Get.find<UserController>().userModel.value.id
                                              ? true
                                              : false);
                                      vendorController.getProductDetailRequest(
                                          vendorController.globalSearchProductList?[index].id ?? 1);
                                    },
                                    orderOnTap: () {
                                      cartController.addToCart(
                                          CartProduct(
                                              vendorController.globalSearchProductList?[index].id
                                                      .toString() ??
                                                  "0",
                                              vendorController.globalSearchProductList![index],
                                              vendorController.globalSearchProductList?[index].price
                                                      .toString() ??
                                                  "0"),
                                          1,
                                          double.parse(vendorController
                                                  .globalSearchProductList?[index].price
                                                  .toString() ??
                                              ""));
                                    },
                                    editProductOnTap: () {
                                      Get.toNamed(routeCreateProduct, arguments: true);
                                      vendorController.dataAssignmentToUpdateProduct(
                                          vendorController.globalSearchProductList![index]);
                                    },
                                  );
                                }),
                          ),
            ],
          ),
        );
      });
    });
  }
}
