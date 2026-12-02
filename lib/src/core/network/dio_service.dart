import 'dart:io';

import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/core/network/extensions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../config/language/locale_keys.dart';
import '../error/exceptions.dart';
import 'configuration_interceptor.dart';
import 'log_interceptor.dart';
import 'network_request.dart';
import 'network_service.dart';

class DioService implements NetworkService {
  late final Dio _dio;

  DioService() {
    _initDio();
  }

  void _initDio() {
    _dio = Dio()
      // ..options.baseUrl = ConstantManager.baseUrl
      ..options.connectTimeout = const Duration(
        seconds: ConstantManager.connectTimeoutDuration,
      )
      ..options.receiveTimeout = const Duration(
        seconds: ConstantManager.recieveTimeoutDuration,
      )
      ..options.responseType = ResponseType.json
      ..interceptors.add(ConfigurationInterceptor());
    if (kDebugMode) {
      _dio.interceptors.add(LoggerInterceptor());
    }
  }

  @override
  void setToken(String token) {
    _dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
  }

  @override
  void removeToken() {
    _dio.options.headers.remove(HttpHeaders.authorizationHeader);
  }

  @override
  Future<Model> callApi<Model>(NetworkRequest networkRequest) async {
    try {
      await networkRequest.prepareRequestData();
      final response = await _dio.request(
        networkRequest.path,
        data: networkRequest.hasBodyAndProgress()
            ? networkRequest.isFormData
                  ? FormData.fromMap(networkRequest.body!)
                  : networkRequest.body
            : networkRequest.body,
        queryParameters: networkRequest.queryParameters,
        onSendProgress: networkRequest.hasBodyAndProgress()
            ? networkRequest.onSendProgress
            : null,
        onReceiveProgress: networkRequest.hasBodyAndProgress()
            ? networkRequest.onReceiveProgress
            : null,
        options: Options(
          method: networkRequest.asString(),
          headers: networkRequest.headers,
        ),
      );
      return response.data;
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  dynamic _handleError(DioException error) {
    final responseData = error.response?.data;
    final validationIssues = _extractValidationIssues(responseData);

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:

      case DioExceptionType.badResponse:
        switch (error.response!.statusCode) {
          case HttpStatus.badRequest:
            throw BadRequestException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.badRequest),
              validationIssues,
              null,
            );
          case HttpStatus.unauthorized:
            // sl<UserCubit>().logout();
            // Go.offAll(OnboardingScreen());
            throw UnauthorizedException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.unauthorized),
              validationIssues,
              null,
            );
          case HttpStatus.notFound:
            throw NotFoundException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.notFound),
              validationIssues,
              null,
            );
          case HttpStatus.conflict:
            throw ConflictException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.serverError),
              validationIssues,
              null,
            );
          case HttpStatus.tooManyRequests:
            throw ConflictException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.serverError),
              validationIssues,
              null,
            );
          case HttpStatus.unprocessableEntity:
            throw ConflictException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.serverError),
              validationIssues,
              null,
            );
          case HttpStatus.internalServerError:
            // throw showServerErrorSheet(Go.navigatorKey.currentContext!, onTryAgain: ()async{});
          case HttpStatus.forbidden:
            throw ServerException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.serverError),
              validationIssues,
              null,
            );
          case HttpStatus.failedDependency:
            throw ServerException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.serverError),
              validationIssues,
              null,
            );
          default:
            throw ServerException(
              error.response?.statusCode ?? 500,
              false,
              _extractErrorMessage(responseData, LocaleKeys.serverError),
              validationIssues,
              null,
            );
        }
      case DioExceptionType.cancel:
        throw ServerException(
          error.response?.statusCode ?? 500,
          false,
          LocaleKeys.intenetWeakness,
          validationIssues,
          null,
        );
      case DioExceptionType.unknown:
        throw ServerException(
          error.response?.statusCode ?? 500,
          false,
          _extractErrorMessage(responseData, LocaleKeys.exceptionError),
          validationIssues,
          null,
        );
      default:
        throw ServerException(
          error.response?.statusCode ?? 500,
          false,
          _extractErrorMessage(responseData, LocaleKeys.exceptionError),
          validationIssues,
          null,
        );
    }
  }

  static List<String> _extractValidationIssues(dynamic data) {
    if (data == null || data is! Map) return [];
    if (data['validation_issues'] is List) {
      return List<String>.from(data['validation_issues']);
    }
    if (data['errors'] is Map) {
      final issues = <String>[];
      (data['errors'] as Map).forEach((_, value) {
        if (value is List) {
          issues.addAll(value.map((e) => e.toString()));
        } else if (value != null) {
          issues.add(value.toString());
        }
      });
      return issues;
    }
    return [];
  }

  static String _extractErrorMessage(dynamic data, String fallback) {
    if (data == null || data is! Map) return fallback;
    final issues = _extractValidationIssues(data);
    if (issues.isNotEmpty) {
      return issues.first;
    }
    final msg = data['message']?.toString();
    if (msg != null && msg.isNotEmpty) {
      return msg;
    }
    return fallback;
  }
}
