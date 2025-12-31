import 'package:fpdart/fpdart.dart';
import 'exceptions.dart';
import 'failures.dart';

Either<Failure, T> handleException<T>(dynamic exception) {
  if (exception is NetworkException) {
    return left(NetworkFailure(message: exception.message));
  } else if (exception is ServerException) {
    return left(ServerFailure(message: exception.message));
  } else if (exception is UnauthorizedException) {
    return left(AuthFailure(message: exception.message));
  } else if (exception is CacheException) {
    return left(CacheFailure(message: exception.message));
  } else if (exception is AppException) {
    return left(ServerFailure(message: exception.message));
  } else {
    return left(ServerFailure(message: 'حدث خطأ غير متوقع'));
  }
}