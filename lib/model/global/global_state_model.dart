class GlobalStateModel {
  GlobalStateModel({
    this.id,
    this.state,
    this.stateCode,
  });

  GlobalStateModel.fromJson(dynamic json) {
    id = json['id'];
    state = json['state'];
    stateCode = json['state_code'];
  }

  int? id;
  String? state;
  dynamic stateCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['state'] = state;
    map['state_code'] = stateCode;

    return map;
  }
}
