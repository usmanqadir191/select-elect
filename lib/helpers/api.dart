import 'dart:convert';
import 'dart:developer';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/utils/util.dart';

class ApiHelper {
  String testingUrl = baseUrl;

  String kStoreType = "StoreType";
  String kStoreList = "StoreList";
  String kLogin = "Login";
  String signUpWithEmail = "register";
  String kProducts = "Products";
  String kStoreCategories = "StoreCategories";

  Map<String, Uri> getApiUrls() {
    return <String, Uri>{
      kStoreType: Uri.parse("$testingUrl/stores-types"),
      kStoreList: Uri.parse("$testingUrl/stores"),
      kLogin: Uri.parse("$testingUrl/login"),
      signUpWithEmail: Uri.parse("$testingUrl/register"),
      kProducts: Uri.parse("$testingUrl/products"),
      kStoreCategories: Uri.parse("$testingUrl/stores/categories"),
    };
  }

  Map<String, String> defaultHeader = {
    "Accept": "application/json",
    "Content-Type": "application/json",
    // "Accept-Language": "en-US"
  };

  Map<String, String> getAuthHeader() {
    // String token = Get.find<AuthController>().token.value;
    return <String, String>{
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Accept-Language": "en-US",
      "charset": "UTF-8",
      // "Authorization": "Bearer $token",
    };
  }

  Future<dynamic> get(
      String apiName, Uri uri, Map<String, String>? header) async {
    log("Header = ${header ?? defaultHeader}");
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        http.Response response = await http.get(
          uri,
          headers: header ?? defaultHeader,
        );
        log("API => Get => Link => ${uri.toString()}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          return jsonDecode(response.body);
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<dynamic> put(String apiName, Uri uri, Map<String, String>? header,
      Map<String, dynamic>? body) async {
    bool internetAvailable = await internetAvailabilityCheck(false);

    if (internetAvailable) {
      try {
        log(body.toString());
        http.Response response =
            await http.put(uri, headers: header ?? defaultHeader, body: body);
        log("API => Put => Link => ${uri.toString()}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          return jsonDecode(response.body);
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<dynamic> post(String apiName, Uri uri, Map<String, String>? header,
      Map<String, dynamic> body) async {
    log("Body = $body");
    log("Header = ${header ?? defaultHeader}");
    log("Url = $uri");
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        http.Response responseData = await http.post(
          uri,
          headers: header ?? defaultHeader,
          body: jsonEncode(body),
        );
        log("API => Post => Link => ${uri.toString()}");
        bool responseGood = await responseIsGoodCheck(apiName, responseData);
        if (responseGood) {
          return jsonDecode(responseData.body);
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<bool> responseIsGoodCheck(
      String apiName, http.Response response) async {
    if (response.statusCode == 404) {
      log("********* Response 404 *********");
      log(apiName);
      log("404==>> ${response.body}.");
      return false;
    } else if (response.statusCode == 422) {
      log("********* Response 422 *********");
      log(apiName);
      log("422=>> ${response.body}.");
      return true;
    } else if (response.statusCode == 400) {
      log("********* Response 400 *********");
      log(apiName);
      log(response.body.toString());
      // log("${response.body}.");
      return false;
    } else if (response.statusCode == 403) {
      log("********* Response 403 *********");
      log(apiName);
      // log("${response.body}.");
      return true;
    } else if (response.statusCode == 401) {
      log("********* Response 401 *********");
      log(apiName);
      // // log("${response.body}.");
      // await Get.find<AuthController>().logoutLocally();
      // Get.offAllNamed(routeSplash);
      return true;
    } else if (response.statusCode == 200 || response.statusCode == 201) {
      log("********* Response Is Good *********");
      log(apiName);
      // log("${response.body}.");
      return true;
    } else if (response.statusCode == 202) {
      log("********* Response 202 *********");
      log(apiName);
      // // log("${response.body}.");
      return true;
    } else {
      log("********* Response ${response.statusCode} UnConfigure *********");
      log(apiName);
      // // log("${response.body}.");
      return false;
    }
  }

  Future<bool> internetAvailabilityCheck(bool fromInternetCheckScreen) async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile ||
        connectivityResult == ConnectivityResult.ethernet ||
        connectivityResult == ConnectivityResult.wifi) {
      return true;
    } else {
      Util.showErrorSnackBar(AppTexts.internetNotAvailable);
      if (fromInternetCheckScreen == false) {
        ///TODO of go to internet not available route
      }
      return false;
    }
  }
}
