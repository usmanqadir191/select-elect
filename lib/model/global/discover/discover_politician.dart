import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/page.dart';

class DiscoverPolitician {
  Page? page;
  GlobalPoliticianModel? politicianDetails;
  int? followers;

  DiscoverPolitician({this.page, this.politicianDetails, this.followers = 0});

  DiscoverPolitician.fromJson(dynamic json) {
    page = json != null ? Page.fromJson(json) : null;
    politicianDetails = json['pageable'] != null
        ? GlobalPoliticianModel.fromJson(json['pageable'])
        : null;
    followers = json['followers'] != null ? (json['followers'].length ?? 0) : 0;
  }
}
