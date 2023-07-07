// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/asset_names.dart';

String? emailValidator(String? value, String? validationError) {
  value = value.toString().trim();

  if (value == 'null' || value.isEmpty) {
    return validationError ?? AppTexts.emptyField;
  } else if (!value.contains("@") || !value.contains(".")) {
    return AppTexts.invalidEmail;
  } else if (value.contains(" ")) {
    return AppTexts.emailContainWhiteSpaces;
  }
  return null;
}

String? emailValidatorEmpty(String? value, String? validationError) {
  value = value.toString();
  if (value == "") {
  } else if (!value.contains("@") || !value.contains(".")) {
    return AppTexts.invalidEmail;
  } else if (value.contains(" ")) {
    return AppTexts.emailContainWhiteSpaces;
  }
  return null;
}

String? passwordValidator(String? value, String? validationError) {
  value = value.toString().trim();
  if (value == 'null' || value.isEmpty) {
    return validationError ?? AppTexts.emptyField;
  } else if (value.length < 6) {
    return AppTexts.passwordLength;
  }
  return null;
}

String? phoneValidator(String? value, String? validationError) {
  value = value.toString().trim();
  if (value == 'null' || value.isEmpty) {
    return validationError ?? AppTexts.emptyField;
  } else {
    return null;
  }
}

String? simpleValidator(String? value, String? validationMsg) {
  value = value.toString().trim();
  if (value == 'null' || value.isEmpty) {
    return validationMsg ?? AppTexts.emptyField;
  }
  return null;
}

///phone input formatters
///
List<TextInputFormatter> phoneInputFormatters() {
  return [
    LengthLimitingTextInputFormatter(10),
    FilteringTextInputFormatter.allow(
      RegExp("[0-9]"),
    ),
  ];
}

const List<Tab> tabs = [
  Tab(
    child: Text(AppTexts.findYourBallot),
  ),
  Tab(
    child: Text(AppTexts.newsfeed),
  ),
  Tab(
    child: Text(AppTexts.campaign),
  ),
];
const List<Tab> homePoliticianProfile = [
  Tab(
    child: Text(AppTexts.details),
  ),
  Tab(
    child: Text(AppTexts.timeline),
  ),
];

const List<Tab> homePoliticianStatsTab = [
  Tab(
    child: Text(AppTexts.follower),
  ),
  Tab(
    child: Text(AppTexts.endorsements),
  ),
  Tab(
    child: Text(AppTexts.likes),
  ),
  Tab(
    child: Text(AppTexts.volunteers),
  ),
];

const List<Tab> postInfoTabs = [
  Tab(
    child: Text(AppTexts.likes),
  ),
  Tab(
    child: Text(AppTexts.shares),
  )
];
final List<String> items = [
  '2000',
  '2004',
  '2008',
  '2012',
  '2016',
  '2020',
];

final List<String> resultImage = [
  AssetNames.candidate,
  AssetNames.candidate1,
  AssetNames.candidate,
  AssetNames.candidate,
];

final List<String> heading = [
  "President of the United States",
  "Vice President of the United States",
  "U.S. Senator",
  "U.S. Senator"
];
final List<String> volunteerTypeList = [
  "Formal",
  "Governance",
  "Non-Formal",
  "Social Action",
  "Project",
  "Other",
];
