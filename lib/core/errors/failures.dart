import 'package:equatable/equatable.dart';

// Failures for Use Cases (Domain Layer)
abstract class Failure extends Equatable {
  final String message;
  final String code;

  const Failure({required this.message, required this.code});

  @override
  List<Object> get props => [message, code];
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'حدث خطأ في الاتصال بالإنترنت'})
      : super(code: 'NETWORK_FAILURE');
}

class ServerFailure extends Failure {
  const ServerFailure({super.message = 'حدث خطأ في السيرفر'})
      : super(code: 'SERVER_FAILURE');
}

class CacheFailure extends Failure {
  const CacheFailure({super.message = 'حدث خطأ في التخزين المحلي'})
      : super(code: 'CACHE_FAILURE');
}

class ValidationFailure extends Failure {
  const ValidationFailure({required super.message})
      : super(code: 'VALIDATION_FAILURE');
}

class AuthFailure extends Failure {
  const AuthFailure( {required super.message})
      : super(code: 'AUTH_FAILURE');
}