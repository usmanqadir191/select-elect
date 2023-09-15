import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/page.dart';

class DiscoverPartyModel {
  Page? page;
  GlobalVendorModel? details;

  DiscoverPartyModel({
    this.page,
    this.details,
  });

  DiscoverPartyModel.fromJson(dynamic json) {
    page = json != null ? Page.fromJson(json) : null;
    details = json['pageable'] != null
        ? GlobalVendorModel.fromJson(json['pageable'])
        : null;
  }
}
