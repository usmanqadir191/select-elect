class CountryModel {
  CountryModel({
    this.name,
  });

  CountryModel.fromJson(dynamic json) {
    name = json['name'];
    countryCode = json['code'];
    flagEmoji = json['emoji'];
    phoneCode = json['dial_code'];
  }

  String? name;
  String? countryCode;
  String? flagEmoji;
  String? phoneCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['code'] = countryCode;
    map['emoji'] = flagEmoji;
    map['dial_code'] = phoneCode;
    return map;
  }
}
