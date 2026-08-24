import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../generated/locale_keys.g.dart';
import 'exception.dart';

Future<T> remoteDataSourceHandler<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      throw NetworkException();
    }
    final errorMessage = e.response?.data['message'] ?? LocaleKeys.auth_serverError.tr();
    throw ServerException(errorMessage);
  } catch (e) {
    throw ServerException('${LocaleKeys.auth_unexpectedError.tr()}: $e');
  }
}