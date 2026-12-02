// To parse this JSON data, do
//
//     final otpRequestsValidationModel = otpRequestsValidationModelFromJson(jsonString);

import 'dart:convert';

OtpRequestsValidationModel otpRequestsValidationModelFromJson(String str) => OtpRequestsValidationModel.fromJson(json.decode(str));

String otpRequestsValidationModelToJson(OtpRequestsValidationModel data) => json.encode(data.toJson());

class OtpRequestsValidationModel {
    final bool? blocked;
    final int? secondsRemaining;
    final int? hoursRemaining;
    final int? minutesRemaining;
    final int? retryAfter;
    final int? otpRequestsRemaining;
    final int? otpRequestsUsed;
    final int? maxOtpRequests;

    OtpRequestsValidationModel({
        required this.blocked,
        required this.secondsRemaining,
        required this.hoursRemaining,
        required this.minutesRemaining,
        required this.retryAfter,
        required this.otpRequestsRemaining,
        required this.otpRequestsUsed,
        required this.maxOtpRequests,
    });

    factory OtpRequestsValidationModel.fromJson(Map<String, dynamic> json) => OtpRequestsValidationModel(
        blocked: json["blocked"],
        secondsRemaining: json["seconds_remaining"],
        hoursRemaining: json["hours_remaining"],
        minutesRemaining: json["minutes_remaining"],
        retryAfter: json["retry_after"],
        otpRequestsRemaining: json["otp_requests_remaining"],
        otpRequestsUsed: json["otp_requests_used"],
        maxOtpRequests: json["max_otp_requests"],
    );

    Map<String, dynamic> toJson() => {
        "blocked": blocked,
        "seconds_remaining": secondsRemaining,
        "hours_remaining": hoursRemaining,
        "minutes_remaining": minutesRemaining,
        "retry_after": retryAfter,
        "otp_requests_remaining": otpRequestsRemaining,
        "otp_requests_used": otpRequestsUsed,
        "max_otp_requests": maxOtpRequests,
    };
}
