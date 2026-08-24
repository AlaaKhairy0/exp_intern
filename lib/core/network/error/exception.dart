import 'package:easy_localization/easy_localization.dart';
import '../../../generated/locale_keys.g.dart';

class ServerException implements Exception {
  final String message;

  ServerException(this.message);
}

class NetworkException implements Exception {
  final String message;

  NetworkException([String? message])
    : message = message ?? LocaleKeys.auth_networkError.tr();
}
