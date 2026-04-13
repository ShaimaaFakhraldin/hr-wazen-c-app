import 'dart:io';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_exceptions.freezed.dart';

class AppExceptions implements Exception {
  AppExceptions({this.message, this.statusCode});

  factory AppExceptions.remote({String? message}) =>
      AppExceptions(message: message);

  factory AppExceptions.storage({String? message}) =>
      AppExceptions(message: message);

  factory AppExceptions.notFound({String? message}) =>
      AppExceptions(message: message, statusCode: StatusCode.notFound.value);

  factory AppExceptions.internalServer({String? message}) => DataException(
        message: message,
        statusCode: StatusCode.internalServer.value,
      );

  factory AppExceptions.business({String? message}) =>
      AppExceptions(message: message, statusCode: StatusCode.business.value);

  factory AppExceptions.firebase({String? message}) =>
      AppExceptions(message: message, statusCode: StatusCode.notFound.value);
  String? message;
  String? statusCode;

  static AppExceptions getDioException(dynamic error) {
    AppExceptions networkExceptions;
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.cancel:
          networkExceptions = NetworkException.requestCancelled();
        case DioExceptionType.connectionTimeout:
          networkExceptions = NetworkException.requestTimeout();
        case DioExceptionType.unknown:
          networkExceptions = NetworkException.noInternetConnection();
        case DioExceptionType.receiveTimeout:
          networkExceptions = NetworkException.sendTimeout();
        case DioExceptionType.badResponse:
          switch (error.response?.statusCode) {
            case 401:
              networkExceptions = NetworkException.unauthorisedRequest();
            case 403:
              networkExceptions = NetworkException.unauthorisedRequest();
            // case 404:
            //   networkExceptions = NetworkException.notFound();
            case 404:
              final errorObject = error.response?.data as Map<String, dynamic>?;
              final message = errorObject?['message'] as String? ?? 'Not Found';
              // Use businessError or a custom factory that accepts the message
              networkExceptions = NetworkException.businessError(
                message,
                '404',
              )..message = message;
            case 409:
              networkExceptions = NetworkException.conflict();
            case 408:
              networkExceptions = NetworkException.requestTimeout();
            case 500:
              networkExceptions = NetworkException.internalServerError();
            case 503:
              networkExceptions = NetworkException.serviceUnavailable();
            // case 400:
            // case 422:
            //   final errorObject = error.response?.data as Map<String, dynamic>?;
            //   final message =
            //       errorObject?['message'] as String? ?? 'Something went wrong';
            //   networkExceptions = NetworkException.businessError(
            //     message,
            //     errorObject?['category'] as String? ?? '',
            //   )..message = message;
          // Inside getDioException -> badResponse switch:
            case 400:
            case 422:
              final errorObject = error.response?.data as Map<String, dynamic>?;
              final message = errorObject?['message'] as String? ?? 'Something went wrong';
              networkExceptions = NetworkException.businessError(
                message,
                errorObject?['category'] as String? ?? '',
              )..message = message;
          // Inside getDioException -> switch (error.response?.statusCode)
          default:
          final messageObject = error.response?.data as Map<String, dynamic>?;
          // Look for 'message' or 'error' keys commonly used by APIs
          final message = messageObject?['message'] as String? ??
          messageObject?['error'] as String? ??
          'Something went wrong';
          networkExceptions = AppExceptions(message: message, statusCode: error.response?.statusCode?.toString());


            // default:
            //   final messageObject =
            //       error.response?.data as Map<String, dynamic>?;
            //   final message = messageObject?['message'] as String? ??
            //       'Something went wrong';
            //   networkExceptions = AppExceptions(message: message);
          }
        case DioExceptionType.sendTimeout:
          networkExceptions = NetworkException.sendTimeout();
        case DioExceptionType.badCertificate:
          networkExceptions = NetworkException.badRequest();
        case DioExceptionType.connectionError:
          networkExceptions = NetworkException.noInternetConnection();
      }
    } else if (error is SocketException) {
      networkExceptions = NetworkException.noInternetConnection();
    } else {
      networkExceptions = NetworkException.unexpectedError();
    }
    return networkExceptions;
  }
}

enum StatusCode {
  notFound('404'),
  business('402'),
  internalServer('500');

  const StatusCode(this.value);

  final String value;
}

@freezed
abstract class NetworkException extends AppExceptions with _$NetworkException {
  NetworkException._();

  factory NetworkException.requestCancelled() = _RequestCancelled;

  factory NetworkException.unauthorisedRequest() = _UnauthorisedRequest;

  factory NetworkException.badRequest() = _BadRequest;

  factory NetworkException.notFound() = _NotFound;

  factory NetworkException.methodNotAllowed() = _MethodNotAllowed;

  factory NetworkException.notAcceptable() = _NotAcceptable;

  factory NetworkException.requestTimeout() = _RequestTimeout;

  factory NetworkException.sendTimeout() = _SendTimeout;

  factory NetworkException.conflict() = _Conflict;

  factory NetworkException.internalServerError() = _InternalServerError;

  factory NetworkException.notImplemented() = _NotImplemented;

  factory NetworkException.serviceUnavailable() = _ServiceUnavailable;

  factory NetworkException.noInternetConnection() = _NoInternetConnection;

  factory NetworkException.formatException() = _FormatException;

  factory NetworkException.unableToProcess() = _UnableToProcess;

  factory NetworkException.defaultError() = _DefaultError;

  factory NetworkException.unexpectedError() = _UnexpectedError;

  factory NetworkException.businessError(String? error, String? code) =
      _BusinessError;
}

class DataException extends AppExceptions {
  DataException({super.message, super.statusCode});
}
