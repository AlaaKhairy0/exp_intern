import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../generated/locale_keys.g.dart';
import 'exception.dart';
import 'failure.dart';

Future<Either<Failure, T>> repositoryHandler<T>(
  Future<T> Function() call,
) async {
  try {
    final result = await call();
    return Right(result);
  } on NetworkException catch (e) {
    return Left(NetworkFailure(e.message));
  } on ServerException catch (e) {
    return Left(ServerFailure(e.message));
  } catch (e) {
    return Left(ServerFailure('${LocaleKeys.auth_unexpectedError.tr()}: $e'));
  }
}
