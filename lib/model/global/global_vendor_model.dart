import 'page.dart';

class GlobalVendorModel {
  GlobalVendorModel(
      {this.id,
      this.name,
      this.isUnionShop,
      this.page,
      this.manifesto,
      this.ideology,
      this.missionStatement,
      this.partyAffiliationId,
      this.partisanship});

  GlobalVendorModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    isUnionShop = json['is_union_shop'];
    manifesto = json['manifesto'];
    ideology = json['ideology'];
    missionStatement = json['mission_statement'];
    partyAffiliationId = json['party_affiliation_id'];
    partisanship = json['partisanship'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
  }

  int? id;
  String? name;
  int? isUnionShop;
  Page? page;
  String? manifesto;
  String? ideology;
  String? missionStatement;
  int? partisanship;
  int? partyAffiliationId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['ideology'] = ideology;
    map['mission_statement'] = missionStatement;
    map['manifesto'] = manifesto;
    map['party_affiliation_id'] = partyAffiliationId;
    map['partisanship'] = partisanship;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    return map;
  }
}
