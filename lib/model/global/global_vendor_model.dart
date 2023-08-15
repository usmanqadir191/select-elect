import 'page.dart';

class GlobalVendorModel {
  GlobalVendorModel({
    this.id,
    this.name,
    this.isUnionShop,
    this.page,
  });

  GlobalVendorModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    isUnionShop = json['is_union_shop'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
  }

  int? id;
  String? name;
  int? isUnionShop;
  Page? page;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['is_union_shop'] = isUnionShop;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    return map;
  }
}
