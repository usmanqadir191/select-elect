import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_event_model.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/global_job_list_model.dart';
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
  List<GlobalJobListingModel>? jobsSearch;
  List<DiscoverEventModel>? suggestedEvent;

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
    if (json[PageTypeEnums.Politician.name] != null) {
      suggestedPoliticians = List<DiscoverPolitician>.from(
          json['Politician'].map((e) => DiscoverPolitician.fromJson(e))).toList();
    }
    if (json[PageTypeEnums.Political_Party.name.replaceAll("_", " ")] != null) {
      suggestedParties = List<DiscoverPartyModel>.from(
          json[PageTypeEnums.Political_Party.name.replaceAll("_", " ")]
              .map((e) => DiscoverPartyModel.fromJson(e))).toList();
    }
    if (json[PageTypeEnums.Organization.name] != null) {
      suggestedOrganizations = List<DiscoverPartyModel>.from(
              json[PageTypeEnums.Organization.name].map((e) => DiscoverPartyModel.fromJson(e)))
          .toList();
    }
    if (json[PageTypeEnums.Business.name] != null) {
      suggestedVendors = List<DiscoverPartyModel>.from(
          json[PageTypeEnums.Business.name].map((e) => DiscoverPartyModel.fromJson(e))).toList();
    }
    if (json[PageTypeEnums.Event.name] != null) {
      suggestedEvent = List<DiscoverEventModel>.from(
          json[PageTypeEnums.Event.name].map((e) => DiscoverEventModel.fromJson(e))).toList();
    }
    if (json[PageTypeEnums.User.name] != null) {
      suggestedUsers =
          List<UserGlobal>.from(json[PageTypeEnums.User.name].map((e) => UserGlobal.fromJson(e)))
              .toList();
    }
    if (json["${PageTypeEnums.Post.name}s"] != null) {
      searchedPosts = List<GlobalTimelineModel>.from(
          json["${PageTypeEnums.Post.name}s"].map((e) => GlobalTimelineModel.fromJson(e))).toList();
    }
    if (json[PageTypeEnums.Issue.name] != null) {
      suggestedIssues = List<DiscoverPartyModel>.from(
          json[PageTypeEnums.Issue.name].map((e) => DiscoverPartyModel.fromJson(e))).toList();
    }
    if (json[PageTypeEnums.jobs.name] != null) {
      jobsSearch = List<GlobalJobListingModel>.from(
          json[PageTypeEnums.jobs.name].map((e) => GlobalJobListingModel.fromJson(e))).toList();
    }
  }
}
