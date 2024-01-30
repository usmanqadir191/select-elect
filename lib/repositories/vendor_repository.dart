import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_create_order_model.dart';
import 'package:select_elect/model/local/add_vendor/product/local_add_product.dart';
import 'package:select_elect/repositories/common_repository.dart';

class VendorRepository extends ApiHelper {
  ///add vendor/business api function
  ///
  Future<GeneralResponseModel?> createVendorRepo(AddVendorModel addVendorModel) async {
    dynamic resultData = await super.post("create vendor", super.getApiUrls()[createVendor]!,
        super.getAuthHeader(), <String, dynamic>{
      "name": addVendorModel.vendorDetailModel?.vendorName,
      "is_union_shop": addVendorModel.vendorDetailModel?.isUnionShop.toString(),
      "about": addVendorModel.vendorDetailModel?.about,
      "email": addVendorModel.vendorContactInfo?.emails?.isNotEmpty == true
          ? addVendorModel.vendorContactInfo?.emails![0]
          : null,
      "phone_number": addVendorModel.vendorContactInfo?.phone?.isNotEmpty == true
          ? addVendorModel.vendorContactInfo?.phone![0]
          : null,
      "city_id": addVendorModel.vendorDetailModel?.cityId,
      "state_id": addVendorModel.vendorDetailModel?.stateId,
      "services": addVendorModel.vendorDetailModel != null &&
              addVendorModel.vendorDetailModel!.servicesTag != null &&
              addVendorModel.vendorDetailModel!.servicesTag!.isNotEmpty
          ? addVendorModel.vendorDetailModel?.servicesTag
          : [],
      "address": addVendorModel.vendorContactInfo?.address,
      "website_link": addVendorModel.vendorContactInfo?.officialWebsite,
      "facebook_link": addVendorModel.vendorContactInfo?.fbLink,
      "twitter_link": addVendorModel.vendorContactInfo?.twitterLink,
      "linked_in_link": addVendorModel.vendorContactInfo?.linkedinLink,
      "youtube_link": addVendorModel.vendorContactInfo?.ytLink,
      "page_type": PageTypeEnums.Business.name
    });
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add politicians listing api function
  ///
  Future<GeneralResponseModel?> getMyVendorsRepo(
      {Map<String, dynamic>? queryParams = ApiHelper.defaultQueryParams}) async {
    dynamic resultData = await super.get(
        "get my vendors",
        super.getApiUrls()[myVendorsListing]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get vendor or business detail api function
  ///
  Future<GeneralResponseModel?> getVendorOrBusinessDetailRepo(int id) async {
    dynamic resultData = await super.get("get vendor/business detail",
        Uri.parse("${super.getApiUrls()[getVendorOrBusinessDetail]!}$id"), super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add vendor api function
  ///
  Future<GeneralResponseModel?> updateVendorPersonalInfoRepo(AddVendorModel addVendorModel) async {
    log("name==> ${addVendorModel.vendorDetailModel?.vendorName}");
    dynamic resultData = await super.put(
        "update vendor personal info",
        Uri.parse(
            "${super.getApiUrls()[updateVendorOrBusinessDetail]!}${addVendorModel.selectedVendorId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "name": addVendorModel.vendorDetailModel?.vendorName,
          "state_id": addVendorModel.vendorDetailModel?.stateId,
          "city_id": addVendorModel.vendorDetailModel?.cityId,
          "is_union_shop": addVendorModel.vendorDetailModel?.isUnionShop.toString(),
          "about": addVendorModel.vendorDetailModel?.about,
          "services": addVendorModel.vendorDetailModel?.servicesTag,
          "page_type": PageTypeEnums.Business.name
        });
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add vendor api function
  ///
  Future<GeneralResponseModel?> updateVendorBusinessContactInfoRepo(
      AddVendorModel addVendorModel) async {
    dynamic resultData = await super.put(
        "update vendor contact info",
        Uri.parse(
            "${super.getApiUrls()[updateVendorOrBusinessDetail]!}${addVendorModel.selectedVendorId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "email": addVendorModel.vendorContactInfo?.emails?.isNotEmpty == true
              ? addVendorModel.vendorContactInfo?.emails![0]
              : null,
          "phone_number": addVendorModel.vendorContactInfo?.phone?.isNotEmpty == true
              ? addVendorModel.vendorContactInfo?.phone![0]
              : null,
          "services": addVendorModel.vendorDetailModel?.servicesTag,
          "website_link": addVendorModel.vendorContactInfo?.officialWebsite,
          "facebook_link": addVendorModel.vendorContactInfo?.fbLink,
          "twitter_link": addVendorModel.vendorContactInfo?.twitterLink,
          "linked_in_link": addVendorModel.vendorContactInfo?.linkedinLink,
          "youtube_link": addVendorModel.vendorContactInfo?.ytLink,
          "state_id": addVendorModel.vendorDetailModel?.stateId,
          "city_id": addVendorModel.vendorDetailModel?.cityId,
          "address": addVendorModel.vendorContactInfo?.address,
          "page_type": PageTypeEnums.Business.name
        });
    return GeneralResponseModel.fromJson(resultData);
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------------Create Product Repo--------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  /// Create Products
  Future<GeneralResponseModel?> createUpdateProductRepo(
      LocalAddProduct localAddProduct, String userId,
      {bool? isFromEdit}) async {
    try {
      // log("local cate pro-->${localAddProduct.categoryId}");
      // log("local sub pro-->${localAddProduct.subCategoryId}");
      // log("local cate name pro-->${localAddProduct.categoryName}");
      // log("local sub cate name pro-->${localAddProduct.subCategoryName}");

      final fields = <String, String>{
        "user_id": userId,
        "product_title": localAddProduct.productName ?? "",
        "is_top_product": "0",

        ///localAddProduct.isTopProduct ?? "0", ---------------------> commenting the top product for the time being
        "price": jsonEncode(double.parse(localAddProduct.price ?? "0")),
        "description": localAddProduct.description ?? "",
      };

      if (localAddProduct.id != null) {
        fields.addAll({"_method": "put"});
      }
      if (localAddProduct.categoryId != null) {
        fields.addAll({"category_id": localAddProduct.categoryId ?? ""});
      } else {
        fields.addAll({"category_name": localAddProduct.categoryName ?? ""});
      }
      if (localAddProduct.subCategoryId != null) {
        fields.addAll({"sub_category_id": localAddProduct.subCategoryId ?? ""});
      } else {
        fields.addAll({"sub_category_name": localAddProduct.subCategoryName ?? ""});
      }

      // if (localAddProduct.subCategoryName != null) {
      //   fields.addAll({"sub_category_name": localAddProduct.subCategoryName ?? ""});
      // }
      // if (localAddProduct.subCategoryName != null) {
      //   fields.addAll({"category_name": localAddProduct.categoryName ?? ""});
      // }

      List<File> files = [];
      for (int i = 0; i < (localAddProduct.productMedia?.length ?? 0); i++) {
        fields.addAll({"media[$i][media_type]": localAddProduct.productMedia![i].mediaType!.name});
        files.add(localAddProduct.productMedia![i].mediaFile!);
      }
      var data = await CommonRepository().createPostMultiPartRequest(
          localAddProduct.id != null
              ? Uri.parse("${super.getApiUrls()[editProduct]!}${localAddProduct.id}")
              : super.getApiUrls()[createProduct]!,
          super.getAuthHeader(),
          files,
          fields);
      return GeneralResponseModel.fromJson(data);
    } catch (e) {
      log("exception in create product request => ${e.toString()}");
      return null;
    }
  }

  ///get product Listing
  Future<GeneralResponseModel?> getProductListingRepo(
      {Map<String, dynamic>? queryParams = ApiHelper.productDefaultParam}) async {
    dynamic resultData = await super.get(
        "get product listing",
        super.getApiUrls()[getBusinessProduct]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get product detail
  Future<GeneralResponseModel?> getProductDetailRepo(int id) async {
    try {
      dynamic resultData = await super.get("get product detail",
          Uri.parse("${super.getApiUrls()[getProductDetail]!}/$id"), super.getAuthHeader());

      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get product detail exception => ${e.toString()}");
      return null;
    }
  }

  ///delete product
  Future<GeneralResponseModel?> deleteProductRepo(int id) async {
    try {
      dynamic resultData = await super.delete("delete product",
          Uri.parse("${super.getApiUrls()[deleteProduct]!}/$id"), super.getAuthHeader());

      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete product exception => ${e.toString()}");
      return null;
    }
  }

  ///product - hide & show
  Future<GeneralResponseModel?> productHideShowRepo(String productId, String status) async {
    try {
      dynamic resultData = await super.post(
          "Product hide/show repo",
          Uri.parse("${super.getApiUrls()[changeProductStatus]!}"),
          super.getAuthHeader(), <String, dynamic>{
        "product_id": productId,
        "status": status,
      });

      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("product hide/show exception=> ${e.toString()}");
      return null;
    }
  }

  ///get Categories
  Future<GeneralResponseModel?> getCategoryRepo(CategoryType type) async {
    dynamic resultData = await super.get(
        "get product categories",
        super.getApiUrls()[getCategories]!.replace(queryParameters: {"type": type.name}),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  Future<GeneralResponseModel?> getTopProductRepo({Map<String, dynamic>? queryParams}) async {
    dynamic resultData = await super.get(
        "get Top-Product listing",
        super.getApiUrls()[getBusinessProduct]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------------CART REPO--------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  /// Create Order
  Future<GeneralResponseModel?> createOrderRepo(
      LocalCreateOrderModel localOrder, String userId) async {
    log(localOrder.toString());
    dynamic resultData = await super.post(
        "create vendor", super.getApiUrls()[createOrder]!, super.getAuthHeader(), <String, dynamic>{
      "note": localOrder.note ?? "",
      "user_id": userId,
      "total_amount": int.parse(localOrder.amount ?? "0"),
      "total_items": int.parse(localOrder.totalItems?.toString() ?? "0"),
      "order_items": localOrder.orderItem,
      "phone_number": localOrder.phoneNumber,
      "email": localOrder.email
    });
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get Order Listing
  Future<GeneralResponseModel?> getOrderListingRepo(
      {Map<String, dynamic>? queryParams = ApiHelper.productDefaultParam}) async {
    dynamic resultData = await super.get(
        "get order listing",
        super.getApiUrls()[orderListing]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  Future<GeneralResponseModel?> getOrderListingBusinessRepo(
      {Map<String, dynamic>? queryParams = ApiHelper.productDefaultParam}) async {
    dynamic resultData = await super.get(
        "get order listing Business",
        super.getApiUrls()[orderListingBusiness]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  /// Order Detail
  Future<GeneralResponseModel?> getOrderDetailRepo(int id) async {
    try {
      dynamic resultData = await super.get("get Order detail",
          Uri.parse("${super.getApiUrls()[orderDetails]!}/$id"), super.getAuthHeader());

      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get Order detail exception => ${e.toString()}");
      return null;
    }
  }
}
