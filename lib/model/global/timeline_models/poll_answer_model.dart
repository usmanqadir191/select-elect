class PoleAnswers {
  PoleAnswers({
    this.id,
    this.pollQuestionId,
    this.answer,
    this.votesCount,
    this.isVoted,
    this.createdBy,
    this.updatedBy,
  });

  PoleAnswers.fromJson(dynamic json) {
    id = json['id'];
    pollQuestionId = json['poll_question_id'];
    answer = json['answer'];
    votesCount = json['votes_count'] ?? 0;
    isVoted = json['is_voted'] ?? 0;
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  int? id;
  int? pollQuestionId;
  String? answer;
  int? votesCount;
  int? isVoted;
  int? createdBy;
  int? updatedBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['poll_question_id'] = pollQuestionId;
    map['answer'] = answer;
    map['votes_count'] = votesCount;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
