import '_google_titles.dart';
import 'candidate.dart';

class FindYourBallot {
  FindYourBallot(
      {this.id,
      this.positionName,
      this.status,
      this.createdBy,
      this.updatedBy,
      this.incumbents,
      this.candidates,
      this.googleTitles,
      this.isOpened = false});

  FindYourBallot.fromJson(dynamic json) {
    id = json['id'];
    positionName = json['position_name'];
    status = json['status'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    if (json['incumbents'] != null) {
      incumbents = [];
    }
    if (json['candidates'] != null) {
      candidates = [];
      json['candidates'].forEach((v) {
        candidates?.add(Candidates.fromJson(v));
      });
    }
    if (json['google_titles'] != null) {
      googleTitles = [];
      json['google_titles'].forEach((v) {
        googleTitles?.add(GoogleTitles.fromJson(v));
      });
    }
    isOpened = false;
  }

  int? id;
  String? positionName;
  dynamic status;
  int? createdBy;
  int? updatedBy;
  List<dynamic>? incumbents;
  List<Candidates>? candidates;
  List<GoogleTitles>? googleTitles;
  bool? isOpened = true;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['position_name'] = positionName;
    map['status'] = status;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    if (incumbents != null) {
      map['incumbents'] = incumbents?.map((v) => v.toJson()).toList();
    }
    if (candidates != null) {
      map['candidates'] = candidates?.map((v) => v.toJson()).toList();
    }
    if (googleTitles != null) {
      map['google_titles'] = googleTitles?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
