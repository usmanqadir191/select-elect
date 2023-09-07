class GlobalPartyLevelModel {
  GlobalPartyLevelModel({
    this.id,
    this.name,
  });

  GlobalPartyLevelModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name']?.toString() ?? (json['position_name']);
  }

  int? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}
