import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import 'api_exception.dart';

/// Base HTTP client for all Verde backend API calls.
///
/// Provides request retry, timeout handling, and consistent error
/// formatting. Feature data sources extend or compose this class.
class ApiClient {
  ApiClient({
    http.Client? client,
    this.baseUrl,
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String? baseUrl;

  static const _defaultTimeout = Duration(seconds: 30);
  static const _maxRetries = 2;

  // ── Public API ──────────────────────────────────────────────────────────

  Future<dynamic> get(
    String path, {
    Map<String, String>? queryParams,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final uri = _buildUri(path, queryParams);
    return _sendWithRetry(
      () => _client.get(uri, headers: _mergeHeaders(headers)),
      timeout,
    );
  }

  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final uri = _buildUri(path);
    return _sendWithRetry(
      () => _client.post(
        uri,
        headers: _mergeHeaders(headers, contentType: 'application/json'),
        body: body != null ? jsonEncode(body) : null,
      ),
      timeout,
    );
  }

  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final uri = _buildUri(path);
    return _sendWithRetry(
      () => _client.put(
        uri,
        headers: _mergeHeaders(headers, contentType: 'application/json'),
        body: body != null ? jsonEncode(body) : null,
      ),
      timeout,
    );
  }

  Future<dynamic> delete(
    String path, {
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final uri = _buildUri(path);
    return _sendWithRetry(
      () => _client.delete(uri, headers: _mergeHeaders(headers)),
      timeout,
    );
  }

  Future<Map<String, dynamic>> postForm(
    String path, {
    required Map<String, String> fields,
    List<http.MultipartFile>? files,
    Duration? timeout,
  }) async {
    final uri = _buildUri(path);
    final request = http.MultipartRequest('POST', uri);
    request.fields.addAll(fields);
    if (files != null) request.files.addAll(files);

    return _sendMultipartWithRetry(request, timeout);
  }

  // ── Internal ────────────────────────────────────────────────────────────

  Uri _buildUri(String path, [Map<String, String>? queryParams]) {
    final resolvedBase = baseUrl ?? '';
    final uri = Uri.parse('$resolvedBase$path');
    if (queryParams != null && queryParams.isNotEmpty) {
      return uri.replace(queryParameters: queryParams);
    }
    return uri;
  }

  Map<String, String> _mergeHeaders(
    Map<String, String>? headers, {
    String? contentType,
  }) {
    final merged = <String, String>{};
    if (contentType != null) merged['Content-Type'] = contentType;
    if (headers != null) merged.addAll(headers);
    return merged;
  }

  Future<dynamic> _sendWithRetry(
    Future<http.Response> Function() request,
    Duration? timeout,
  ) async {
    final effectiveTimeout = timeout ?? _defaultTimeout;
    Object? lastError;

    for (var attempt = 0; attempt <= _maxRetries; attempt++) {
      try {
        final response = await request().timeout(effectiveTimeout);
        final payload = _decode(response.body);

        if (response.statusCode >= 200 && response.statusCode < 300) {
          return payload;
        }

        final message = _extractMessage(payload) ??
            'Request failed with status ${response.statusCode}';

        if (!_isRetriable(response.statusCode) || attempt == _maxRetries) {
          throw ApiException(message, statusCode: response.statusCode);
        }

        lastError = ApiException(message, statusCode: response.statusCode);
      } on http.ClientException catch (e) {
        lastError = NetworkException(e.message);
        if (attempt == _maxRetries) rethrow;
      } on TimeoutException {
        lastError = const TimeoutException('Request timed out');
        if (attempt == _maxRetries) rethrow;
      } on ApiException {
        rethrow;
      } catch (e) {
        lastError = e;
        if (attempt == _maxRetries) rethrow;
      }

      await Future.delayed(Duration(milliseconds: 300 * (attempt + 1)));
    }

    throw lastError ?? const ApiException('Request failed');
  }

  Future<Map<String, dynamic>> _sendMultipartWithRetry(
    http.MultipartRequest request,
    Duration? timeout,
  ) async {
    final effectiveTimeout = timeout ?? _defaultTimeout;

    try {
      final streamed = await request.send().timeout(effectiveTimeout);
      final response = await http.Response.fromStream(streamed);
      final payload = _decode(response.body) as Map<String, dynamic>? ?? {};

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return payload;
      }
      throw ApiException(
        _extractMessage(payload) ?? 'Upload failed',
        statusCode: response.statusCode,
      );
    } on http.ClientException catch (e) {
      throw NetworkException(e.message);
    } on TimeoutException {
      throw const TimeoutException('Upload timed out');
    }
  }

  dynamic _decode(String body) {
    try {
      return jsonDecode(body);
    } catch (_) {
      return body;
    }
  }

  String? _extractMessage(dynamic payload) {
    if (payload is Map) {
      return (payload['detail'] ??
              payload['message'] ??
              payload['error'])
          ?.toString();
    }
    if (payload is String) return payload;
    return null;
  }

  bool _isRetriable(int statusCode) {
    return statusCode == 408 ||
        statusCode == 425 ||
        statusCode == 429 ||
        statusCode >= 500;
  }

  void dispose() => _client.close();
}

// ── Convenient factory constructors ──────────────────────────────────────

/// An [ApiClient] pointed at the hotels / stays backend.
ApiClient createHotelsClient() =>
    ApiClient(baseUrl: AppConfig.hotelsApiBaseUrl);

/// An [ApiClient] pointed at the flights backend.
ApiClient createFlightsClient() =>
    ApiClient(baseUrl: AppConfig.flightsApiBaseUrl);

/// An [ApiClient] pointed at the trip-AI backend.
ApiClient createTripAiClient() =>
    ApiClient(baseUrl: AppConfig.tripAiBaseUrl);

/// An [ApiClient] pointed at the places / scraper backend.
ApiClient createPlacesClient() =>
    ApiClient(baseUrl: AppConfig.placesApiBaseUrl);
