class PartyDetail {
  PartyDetail({
    this.id,
    this.name,
    this.partyAffiliationId,
    this.ideology,
    this.missionStatement,
    this.manifesto,
    this.createdAt,
    this.updatedAt,
  });

  PartyDetail.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    partyAffiliationId = json['party_affiliation_id'];
    ideology = json['ideology'];
    missionStatement = json['mission_statement'];
    manifesto = json['manifesto'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  String? name;
  dynamic partyAffiliationId;
  String? ideology;
  dynamic missionStatement;
  dynamic manifesto;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['party_affiliation_id'] = partyAffiliationId;
    map['ideology'] = ideology;
    map['mission_statement'] = missionStatement;
    map['manifesto'] = manifesto;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
