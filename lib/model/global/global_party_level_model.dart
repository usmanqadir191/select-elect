class GlobalPartyLevelModel {
  GlobalPartyLevelModel({this.id, this.slug, this.name});

  GlobalPartyLevelModel.fromJson(dynamic json) {
    id = json['id'];
    slug = json['slug'];
    name = json['name']?.toString() ?? (json['position_name']);
  }

  int? id;
  String? slug;
  String? name;

  Map<dynamic, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['slug'] = slug;
    map['name'] = name;
    return map;
  }
}
