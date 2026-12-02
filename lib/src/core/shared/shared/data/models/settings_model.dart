// To parse this JSON data, do
//
//     final settingsModel = settingsModelFromJson(jsonString);

import 'dart:convert';

SettingsModel settingsModelFromJson(String str) =>
    SettingsModel.fromJson(json.decode(str));

String settingsModelToJson(SettingsModel data) => json.encode(data.toJson());

class SettingsModel {
  final AppStatus appStatus;
  final Referral? referral;
  final Contact? contact;
  final Social? social;
  final String? terms;
  final String? policy;
  final String? counterDate;

  SettingsModel({
    required this.appStatus,
    required this.referral,
    required this.contact,
    required this.social,
    required this.terms,
    required this.policy,
    required this.counterDate,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) => SettingsModel(
    appStatus: AppStatus.fromString(json["app_status"]),
    referral: json["referral"] != null
        ? Referral.fromJson(json["referral"])
        : null,
    contact: json["contact"] != null ? Contact.fromJson(json["contact"]) : null,
    social: json["social"] != null ? Social.fromJson(json["social"]) : null,
    terms: json["terms"],
    policy: json["policy"],
    counterDate: json["counter_date"],
  );

  Map<String, dynamic> toJson() => {
    "app_status": appStatus,
    "referral": referral?.toJson(),
    "contact": contact?.toJson(),
    "social": social?.toJson(),
    "terms": terms,
    "policy": policy,
    "counter_date": counterDate,
  };
}

enum AppStatus {
  inreview,
  production;

  factory AppStatus.fromString(String name) {
    return AppStatus.values.firstWhere((e) => e.name == name);
  }
}

class Contact {
  final String? phone;
  final String? email;
  final String? headOffice;
  final String? locationLink;

  Contact({
    required this.phone,
    required this.email,
    required this.headOffice,
    required this.locationLink,
  });

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
    phone: json["phone"],
    email: json["email"],
    headOffice: json["head_office"],
    locationLink: json["location_link"],
  );

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "email": email,
    "head_office": headOffice,
    "location_link": locationLink,
  };
}

class Referral {
  final String? maxReferrals;
  final num? beneficiaryFirstFundBonus;
  final num? referrerBonusAmount;
  final num? refereeBonusAmount;

  Referral({
    required this.maxReferrals,
    required this.beneficiaryFirstFundBonus,
    required this.referrerBonusAmount,
    required this.refereeBonusAmount,
  });

  factory Referral.fromJson(Map<String, dynamic> json) => Referral(
    maxReferrals: json["max_referrals"],
    beneficiaryFirstFundBonus: json['beneficiary_first_fund_bonus'],
    referrerBonusAmount: json['referrer_bonus_amount'],
    refereeBonusAmount: json['referee_bonus_amount'],
  );

  Map<String, dynamic> toJson() => {
    "max_referrals": maxReferrals,
    "beneficiary_first_fund_bonus": beneficiaryFirstFundBonus,
    "referrer_bonus_amount": referrerBonusAmount,
    "referee_bonus_amount": refereeBonusAmount,
  };
}

class Social {
  final String? facebook;
  final String? x;
  final String? linkedin;
  final String? instagram;
  final String? threads;
  final String? youtube;
  final String? tiktok;
  final String? snapchat;

  Social({
    required this.facebook,
    required this.x,
    required this.linkedin,
    required this.instagram,
    required this.threads,
    required this.youtube,
    required this.tiktok,
    required this.snapchat,
  });

  factory Social.fromJson(Map<String, dynamic> json) => Social(
    facebook: json["facebook"],
    x: json["x"],
    linkedin: json["linkedin"],
    instagram: json["instagram"],
    threads: json["threads"],
    youtube: json["youtube"],
    tiktok: json["tiktok"],
    snapchat: json["snapchat"],
  );

  Map<String, dynamic> toJson() => {
    "facebook": facebook,
    "x": x,
    "linkedin": linkedin,
    "instagram": instagram,
    "threads": threads,
    "youtube": youtube,
    "tiktok": tiktok,
    "snapchat": snapchat,
  };
}
