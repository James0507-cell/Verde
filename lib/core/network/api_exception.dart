/// API exception wrapping HTTP errors with structured messages.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.data});

  final String message;
  final int? statusCode;
  final Map<String, dynamic>? data;

  @override
  String toString() =>
      'ApiException($statusCode): $message';
}

/// Network connectivity exception.
class NetworkException extends ApiException {
  const NetworkException(super.message, {super.statusCode, super.data});
}

/// Timeout exception for long-running requests.
class TimeoutException extends ApiException {
  const TimeoutException(super.message, {super.statusCode, super.data});
}
