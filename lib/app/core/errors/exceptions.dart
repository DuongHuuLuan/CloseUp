sealed class AppException implements Exception {
  final String title;
  final String message;
  final Object? cause;
  final StackTrace? stackTrace;
  const AppException({
    required this.title,
    required this.message,
    this.cause,
    this.stackTrace,
  });
  @override
  String toString() => '$title: $message';
}

class NetworkException extends AppException {
  const NetworkException({
    super.title = 'Network Error',
    super.message = 'Please check your internet connection and try again.',
    super.cause,
    super.stackTrace,
  });
}

class ConnectionException extends AppException {
  const ConnectionException({
    super.title = 'Connection Error',
    super.message = 'Failed to connect to the server. Please try again later.',
    super.cause,
    super.stackTrace,
  });
}

class SignupException extends AppException {
  const SignupException({
    super.title = 'Signup Error',
    super.message = 'Please check your signup details and try again.',
    super.cause,
    super.stackTrace,
  });
}

class LoginException extends AppException {
  const LoginException({
    super.title = 'Login Error',
    super.message = 'Please check your login details and try again.',
    super.cause,
    super.stackTrace,
  });
}

class AuthException extends AppException {
  const AuthException({
    super.title = 'Authentication Error',
    super.message = 'Please login again to continue.',
    super.cause,
    super.stackTrace,
  });
}

class PermissionDeniedException extends AppException {
  const PermissionDeniedException({
    super.title = 'Permission Denied',
    super.message = 'You do not have permission to perform this action.',
    super.cause,
    super.stackTrace,
  });
}

class NotFoundException extends AppException {
  const NotFoundException({
    super.title = 'Not Found',
    super.message = 'The requested resource was not found.',
    super.cause,
    super.stackTrace,
  });
}

class ServerException extends AppException {
  const ServerException({
    super.title = 'Server Error',
    super.message = 'An error occurred on the server. Please try again later.',
    super.cause,
    super.stackTrace,
  });
}

class UnknownException extends AppException {
  const UnknownException({
    super.title = 'Unknown Error',
    super.message = 'An unknown error occurred. Please try again later.',
    super.cause,
    super.stackTrace,
  });
}

class ChangeEmailException extends AppException {
  const ChangeEmailException({
    super.title = 'Lỗi Thay đổi Email',
    super.message = 'Yêu cầu thay đổi email không hợp lệ.',
  });
}
