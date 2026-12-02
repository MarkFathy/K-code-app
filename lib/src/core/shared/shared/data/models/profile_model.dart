// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

import 'dart:convert';

ProfileModel profileModelFromJson(String str) =>
    ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
  final Beneficiary beneficiary;
  final List<Fund> funds;
  final int fundsCount;

  ProfileModel({
    required this.beneficiary,
    required this.funds,
    required this.fundsCount,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    beneficiary: Beneficiary.fromJson(json["beneficiary"]),
    funds: List<Fund>.from(json["funds"].map((x) => Fund.fromJson(x))),
    fundsCount: json["funds_count"],
  );

  Map<String, dynamic> toJson() => {
    "beneficiary": beneficiary.toJson(),
    "funds": List<dynamic>.from(funds.map((x) => x.toJson())),
    "funds_count": fundsCount,
  };
}

class Beneficiary {
  final int id;
  final String phone;
  final String firstName;
  final String lastName;
  final String? otp;
  final dynamic otpVerifiedAt;
  final DateTime? otpExpiresAt;
  final String email;
  final String? referCode;
  final String? referCodeFrom;
  final String? referralCount;
  final String? referralEarnings;
  final String? maxReferrals;
  final String? registrationEarned;
  final String? fundEarned;
  final DateTime? birthDate;
  final String? gender;
  final String? active;
  final String? numberOfLogin;
  final String? fcmToken;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;
  final String? countryId;
  final String? cityId;
  final bool? stopNotifcations;
  final Country? country;
  final City? city;

  Beneficiary({
    required this.id,
    required this.phone,
    required this.firstName,
    required this.lastName,
    required this.otp,
    required this.otpVerifiedAt,
    required this.otpExpiresAt,
    required this.email,
    required this.referCode,
    required this.referCodeFrom,
    required this.referralCount,
    required this.referralEarnings,
    required this.maxReferrals,
    required this.registrationEarned,
    required this.fundEarned,
    required this.birthDate,
    required this.gender,
    required this.active,
    required this.numberOfLogin,
    required this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.countryId,
    required this.cityId,
    required this.stopNotifcations,
    required this.country,
    required this.city,
  });

  factory Beneficiary.fromJson(Map<String, dynamic> json) => Beneficiary(
    id: json["id"],
    phone: json["phone"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    otp: json["otp"],
    otpVerifiedAt: json["otp_verified_at"],
    otpExpiresAt: json["otp_expires_at"] != null
        ? DateTime.parse(json["otp_expires_at"])
        : null,
    email: json["email"],
    referCode: json["refer_code"],
    referCodeFrom: json["refer_code_from"],
    referralCount: json["referral_count"],
    referralEarnings: json["referral_earnings"],
    maxReferrals: json["max_referrals"],
    registrationEarned: json["registration_earned"],
    fundEarned: json["fund_earned"],
    birthDate: json["birth_date"] != null
        ? DateTime.parse(json["birth_date"])
        : null,
    gender: json["gender"],
    active: json["active"],
    numberOfLogin: json["number_of_login"],
    fcmToken: json["fcm_token"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    countryId: json["country_id"],
    cityId: json["city_id"],
    stopNotifcations: json["stop_notifcations"],
    country: json["country"] != null ? Country.fromJson(json["country"]) : null,
    city: City.fromJson(json["city"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "phone": phone,
    "first_name": firstName,
    "last_name": lastName,
    "otp": otp,
    "otp_verified_at": otpVerifiedAt,
    "otp_expires_at": otpExpiresAt?.toIso8601String(),
    "email": email,
    "refer_code": referCode,
    "refer_code_from": referCodeFrom,
    "referral_count": referralCount,
    "referral_earnings": referralEarnings,
    "max_referrals": maxReferrals,
    "registration_earned": registrationEarned,
    "fund_earned": fundEarned,
    "birth_date":
        "${birthDate?.year.toString().padLeft(4, '0')}-${birthDate?.month.toString().padLeft(2, '0')}-${birthDate?.day.toString().padLeft(2, '0')}",
    "gender": gender,
    "active": active,
    "number_of_login": numberOfLogin,
    "fcm_token": fcmToken,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "country_id": countryId,
    "city_id": cityId,
    "stop_notifcations": stopNotifcations,
    "country": country?.toJson(),
    "city": city?.toJson(),
  };
}

class City {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;
  final String countryId;
  final String active;

  City({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.countryId,
    required this.active,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    id: json["id"],
    name: json["name"],
    nameAr: json["name_ar"],
    nameEn: json["name_en"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    countryId: json["country_id"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "name_ar": nameAr,
    "name_en": nameEn,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "country_id": countryId,
    "active": active,
  };
}

class Country {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String shortCode;
  final String active;
  final dynamic createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;
  final String sorting;
  final Image image;
  final List<Image> media;

  Country({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.shortCode,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.sorting,
    required this.image,
    required this.media,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    id: json["id"],
    name: json["name"],
    nameAr: json["name_ar"],
    nameEn: json["name_en"],
    shortCode: json["short_code"],
    active: json["active"],
    createdAt: json["created_at"],
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    sorting: json["sorting"],
    image: Image.fromJson(json["image"]),
    media: List<Image>.from(json["media"].map((x) => Image.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "name_ar": nameAr,
    "name_en": nameEn,
    "short_code": shortCode,
    "active": active,
    "created_at": createdAt,
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "sorting": sorting,
    "image": image.toJson(),
    "media": List<dynamic>.from(media.map((x) => x.toJson())),
  };
}

class Image {
  final int id;
  final String modelType;
  final String modelId;
  final String uuid;
  final String collectionName;
  final String name;
  final String fileName;
  final String mimeType;
  final String disk;
  final String conversionsDisk;
  final String size;
  final List<dynamic> manipulations;
  final List<dynamic> customProperties;
  final List<dynamic> generatedConversions;
  final List<dynamic> responsiveImages;
  final String orderColumn;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String url;
  final String thumbnail;
  final String preview;
  final String originalUrl;
  final String previewUrl;

  Image({
    required this.id,
    required this.modelType,
    required this.modelId,
    required this.uuid,
    required this.collectionName,
    required this.name,
    required this.fileName,
    required this.mimeType,
    required this.disk,
    required this.conversionsDisk,
    required this.size,
    required this.manipulations,
    required this.customProperties,
    required this.generatedConversions,
    required this.responsiveImages,
    required this.orderColumn,
    required this.createdAt,
    required this.updatedAt,
    required this.url,
    required this.thumbnail,
    required this.preview,
    required this.originalUrl,
    required this.previewUrl,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    id: json["id"],
    modelType: json["model_type"],
    modelId: json["model_id"],
    uuid: json["uuid"],
    collectionName: json["collection_name"],
    name: json["name"],
    fileName: json["file_name"],
    mimeType: json["mime_type"],
    disk: json["disk"],
    conversionsDisk: json["conversions_disk"],
    size: json["size"],
    manipulations: List<dynamic>.from(json["manipulations"].map((x) => x)),
    customProperties: List<dynamic>.from(
      json["custom_properties"].map((x) => x),
    ),
    generatedConversions: List<dynamic>.from(
      json["generated_conversions"].map((x) => x),
    ),
    responsiveImages: List<dynamic>.from(
      json["responsive_images"].map((x) => x),
    ),
    orderColumn: json["order_column"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    url: json["url"],
    thumbnail: json["thumbnail"],
    preview: json["preview"],
    originalUrl: json["original_url"],
    previewUrl: json["preview_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "model_type": modelType,
    "model_id": modelId,
    "uuid": uuid,
    "collection_name": collectionName,
    "name": name,
    "file_name": fileName,
    "mime_type": mimeType,
    "disk": disk,
    "conversions_disk": conversionsDisk,
    "size": size,
    "manipulations": List<dynamic>.from(manipulations.map((x) => x)),
    "custom_properties": List<dynamic>.from(customProperties.map((x) => x)),
    "generated_conversions": List<dynamic>.from(
      generatedConversions.map((x) => x),
    ),
    "responsive_images": List<dynamic>.from(responsiveImages.map((x) => x)),
    "order_column": orderColumn,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "url": url,
    "thumbnail": thumbnail,
    "preview": preview,
    "original_url": originalUrl,
    "preview_url": previewUrl,
  };
}

class Fund {
  final int id;
  final String amount;
  final String numberOfMonth;
  final String amountForMonth;
  final String numberOfTurn;
  final String myOrderNumber;
  final String? referCode;
  final String areJoinBefor;
  final String? howManyFindJoinInIt;
  final String favoritePaymentMethod;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? deletedAt;
  final String fundOwnerId;
  final List<PurposeOfFund> purposeOfFunds;

  Fund({
    required this.id,
    required this.amount,
    required this.numberOfMonth,
    required this.amountForMonth,
    required this.numberOfTurn,
    required this.myOrderNumber,
    required this.referCode,
    required this.areJoinBefor,
    required this.howManyFindJoinInIt,
    required this.favoritePaymentMethod,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.fundOwnerId,
    required this.purposeOfFunds,
  });

  factory Fund.fromJson(Map<String, dynamic> json) => Fund(
    id: json["id"],
    amount: json["amount"],
    numberOfMonth: json["number_of_month"],
    amountForMonth: json["amount_for_month"],
    numberOfTurn: json["number_of_turn"],
    myOrderNumber: json["my_order_number"],
    referCode: json["refer_code"],
    areJoinBefor: json["are_join_befor"],
    howManyFindJoinInIt: json["how_many_find_join_in_it"],
    favoritePaymentMethod: json["favorite_payment_method"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    fundOwnerId: json["fund_owner_id"],
    purposeOfFunds: List<PurposeOfFund>.from(
      json["purpose_of_funds"].map((x) => PurposeOfFund.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "amount": amount,
    "number_of_month": numberOfMonth,
    "amount_for_month": amountForMonth,
    "number_of_turn": numberOfTurn,
    "my_order_number": myOrderNumber,
    "refer_code": referCode,
    "are_join_befor": areJoinBefor,
    "how_many_find_join_in_it": howManyFindJoinInIt,
    "favorite_payment_method": favoritePaymentMethod,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "fund_owner_id": fundOwnerId,
    "purpose_of_funds": List<dynamic>.from(
      purposeOfFunds.map((x) => x.toJson()),
    ),
  };
}

class PurposeOfFund {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String parentId;

  PurposeOfFund({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.parentId,
  });

  factory PurposeOfFund.fromJson(Map<String, dynamic> json) => PurposeOfFund(
    id: json["id"],
    name: json["name"],
    nameAr: json["name_ar"],
    nameEn: json["name_en"],
    parentId: json["parent_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "name_ar": nameAr,
    "name_en": nameEn,
    "parent_id": parentId,
  };
}
