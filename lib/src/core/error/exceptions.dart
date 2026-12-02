import 'package:equatable/equatable.dart';
import 'package:k_code/src/core/error/otp_requests_validation_model.dart';

class ServerException extends Equatable implements Exception {
  final int statusCode;
  final bool success;
  final String message;
  final List<String>? validationIssues;
  final OtpRequestsValidationModel? otpRequestsValidationModel;

  const ServerException(
    this.statusCode,
    this.success,
    this.message,
    this.validationIssues,
    this.otpRequestsValidationModel,
  );

  @override
  List<Object?> get props => [
    statusCode,
    success,
    message,
    validationIssues,
    otpRequestsValidationModel,
  ];
}

class FetchDataException extends ServerException {
  const FetchDataException(
    super.statusCode,
    super.success,
    super.message,
    super.validationIssues,
    super.otpRequestsValidationModel,
  );
}

class BadRequestException extends ServerException {
  const BadRequestException(
    super.statusCode,
    super.success,
    super.message,
    super.validationIssues,
    super.otpRequestsValidationModel,
  );
}

class UnauthorizedException extends ServerException {
  const UnauthorizedException(
    super.statusCode,
    super.success,
    super.message,
    super.validationIssues,
    super.otpRequestsValidationModel,
  );
}

class NotFoundException extends ServerException {
  const NotFoundException(
    super.statusCode,
    super.success,
    super.message,
    super.validationIssues,
    super.otpRequestsValidationModel,
  );
}

class ConflictException extends ServerException {
  const ConflictException(
    super.statusCode,
    super.success,
    super.message,
    super.validationIssues,
    super.otpRequestsValidationModel,
  );
}
