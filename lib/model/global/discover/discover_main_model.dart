import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';

class DiscoverMainModel {
  List<DiscoverPolitician>? suggestedPoliticians;
  List<DiscoverPartyModel>? suggestedVendors,
      suggestedParties,
      suggestedOrganizations,
      suggestedIssues;
  List<UserGlobal>? suggestedUsers;
  List<GlobalTimelineModel>? searchedPosts;

  ///default constructor
  DiscoverMainModel({
    this.suggestedPoliticians,
    this.suggestedParties,
    this.suggestedOrganizations,
    this.suggestedVendors,
    this.suggestedIssues,
    this.searchedPosts,
  });

  ///from json method to format data from json to dart
  DiscoverMainModel.fromJson(dynamic json) {
    if (json['Politician'] != null) {
      suggestedPoliticians = List<DiscoverPolitician>.from(
              json['Politician'].map((e) => DiscoverPolitician.fromJson(e)))
          .toList();
    }
    if (json['Political Party'] != null) {
      suggestedParties = List<DiscoverPartyModel>.from(json['Political Party']
          .map((e) => DiscoverPartyModel.fromJson(e))).toList();
    }
    if (json['Organization'] != null) {
      suggestedOrganizations = List<DiscoverPartyModel>.from(
              json['Organization'].map((e) => DiscoverPartyModel.fromJson(e)))
          .toList();
    }
    if (json['Vendor'] != null) {
      suggestedVendors = List<DiscoverPartyModel>.from(
          json['Vendor'].map((e) => DiscoverPartyModel.fromJson(e))).toList();
    }
    if (json['User'] != null) {
      suggestedUsers =
          List<UserGlobal>.from(json['User'].map((e) => UserGlobal.fromJson(e)))
              .toList();
    }
    if (json['Posts'] != null) {
      searchedPosts = List<GlobalTimelineModel>.from(
          json['Posts'].map((e) => GlobalTimelineModel.fromJson(e))).toList();
    }
  }
}
