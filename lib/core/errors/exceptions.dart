// App Exceptions
class AppException implements Exception {
  final String message;
  final String code;

  const AppException({required this.message, required this.code});

  @override
  String toString() => 'AppException: $message (Code: $code)';
}

// Specific Exceptions
class NetworkException extends AppException {
  const NetworkException({super.message = 'حدث خطأ في الاتصال بالإنترنت'})
      : super(code: 'NETWORK_ERROR');
}

class ServerException extends AppException {
  const ServerException({super.message = 'حدث خطأ في السيرفر'})
      : super(code: 'SERVER_ERROR');
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({super.message = 'غير مصرح بالدخول'})
      : super(code: 'UNAUTHORIZED');
}

class CacheException extends AppException {
  const CacheException({super.message = 'حدث خطأ في التخزين المحلي'})
      : super(code: 'CACHE_ERROR');
}