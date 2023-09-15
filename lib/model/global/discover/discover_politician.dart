import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/page.dart';

class DiscoverPolitician {
  Page? page;
  GlobalPoliticianModel? politicianDetails;

  DiscoverPolitician({
    this.page,
    this.politicianDetails,
  });

  DiscoverPolitician.fromJson(dynamic json) {
    page = json != null ? Page.fromJson(json) : null;
    politicianDetails = json['pageable'] != null
        ? GlobalPoliticianModel.fromJson(json['pageable'])
        : null;
  }
}
