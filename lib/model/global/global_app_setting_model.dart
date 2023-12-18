class GlobalAppSettingModel {
  int? id;
  String? key;
  String? type;
  String? value;
  String? createdAt;
  String? updatedAt;

  GlobalAppSettingModel({this.id, this.key, this.type, this.value, this.createdAt, this.updatedAt});

  GlobalAppSettingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    key = json['key'];
    type = json['type'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['key'] = key;
    data['type'] = type;
    data['value'] = value;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
