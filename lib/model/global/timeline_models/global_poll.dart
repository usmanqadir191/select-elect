import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';

class GlobalPollModel {
  GlobalPollModel({
    this.id,
    this.pollId,
    this.question,
    this.poleAnswers,
    this.createdBy,
    this.updatedBy,
  });

  GlobalPollModel.fromJson(dynamic json) {
    id = json['id'];
    pollId = json['poll_id'];
    question = json['question'];
    if (json['pole_answers'] != null) {
      poleAnswers = [];
      json['pole_answers'].forEach((v) {
        poleAnswers?.add(PoleAnswers.fromJson(v));
      });
    }
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  int? id;
  dynamic pollId;
  String? question;
  List<PoleAnswers>? poleAnswers;
  int? createdBy;
  int? updatedBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['poll_id'] = pollId;
    map['question'] = question;
    if (poleAnswers != null) {
      map['pole_answers'] = poleAnswers?.map((v) => v.toJson()).toList();
    }
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
