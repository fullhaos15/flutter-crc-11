import 'dart:io';

import 'package:dio/dio.dart';

import 'package:clean_shop/core/error/exceptions.dart';

/// Обёртка над Dio. Знает про HTTP и превращает DioException
/// в собственные исключения. Больше никто Dio не использует.
class RestClient {
  RestClient(this._dio);

  final Dio _dio;

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      throw _map(e);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const UnknownException();
    }
  }

  AppException _map(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkException();
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode ?? 0;
        if (code == 401 || code == 403) return const UnauthorizedException();
        if (code >= 400 && code < 500) return const ValidationException();
        if (code >= 500) return const ServerException();
        return const UnknownException();
      default:
        // cancel, badCertificate, transformTimeout (новые версии Dio), unknown
        if (e.error is SocketException) return const NetworkException();
        return const UnknownException();
    }
  }
}
