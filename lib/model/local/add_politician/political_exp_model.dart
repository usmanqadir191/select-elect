class PoliticalExperienceModel {
  int? electionYear;
  bool? wasElected;
  String? state;
  String? partyAffiliation;
  String? position;
  String? typeOfElection;

  PoliticalExperienceModel(
      {this.electionYear,
      this.wasElected = false,
      this.state,
      this.partyAffiliation,
      this.position,
      this.typeOfElection});
}
