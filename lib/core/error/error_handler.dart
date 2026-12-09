
import 'package:dio/dio.dart';

import 'failures.dart';

/// Maps [DioException] and unexpected errors into domain [Failure] objects.
class ErrorHandler {
  ErrorHandler._();

  static Failure handle(Object error) {
    if (error is Failure) {
      return error;
    }

    if (error is DioException) {
      return _handleDioException(error);
    }

    return const UnknownFailure();
  }

  static Failure _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const TimeoutFailure();
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badCertificate:
        return const ServerFailure(
          message: 'Secure connection failed. Please try again.',
        );
      case DioExceptionType.cancel:
        return const UnknownFailure(message: 'Request was cancelled.');
      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);
      case DioExceptionType.unknown:
        return const UnknownFailure();
    }
  }

  static Failure _handleBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final serverMessage = _extractMessage(response?.data);

    if (statusCode == 401 || statusCode == 403) {
      return UnauthorizedFailure(
        message:
            serverMessage ?? 'Your session has expired. Please sign in again.',
        statusCode: statusCode,
      );
    }

    if (statusCode == 400 || statusCode == 422) {
      return ValidationFailure(
        message: serverMessage ?? 'Please check the entered information.',
        statusCode: statusCode,
      );
    }

    if (statusCode == 404) {
      return ServerFailure(
        message: serverMessage ?? 'The requested resource was not found.',
        statusCode: statusCode,
      );
    }

    if (statusCode != null && statusCode >= 500) {
      return ServerFailure(
        message: serverMessage ?? 'Server error. Please try again later.',
        statusCode: statusCode,
      );
    }

    return ServerFailure(
      message: serverMessage ?? 'Something went wrong. Please try again.',
      statusCode: statusCode,
    );
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final msg = data['message'] ?? data['error'] ?? data['detail'];
      if (msg is String && msg.trim().isNotEmpty) {
        return msg.trim();
      }
    }
    return null;
  }
}
