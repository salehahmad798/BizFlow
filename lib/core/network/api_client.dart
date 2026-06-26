import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import 'api_exception.dart';
import 'api_interceptor.dart';
import 'api_response.dart';

class ApiClient extends GetxService {
  static ApiClient get to => Get.find();

  final http.Client _client = http.Client();
  final Connectivity _connectivity = Connectivity();

  Map<String, String> get _defaultHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  Future<bool> _hasConnection() async {
    final result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  Future<Map<String, String>> _buildHeaders(Map<String, String>? extra) async {
    var headers = {..._defaultHeaders, ...?extra};
    headers = await ApiInterceptorChain.applyAuth(headers);
    return headers;
  }

  Future<ApiResponse<Map<String, dynamic>>> get(
    String path, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
    int retries = 0,
  }) async {
    return _request(
      () async {
        final uri = Uri.parse('${AppConfig.apiBaseUrl}$path').replace(
          queryParameters: queryParameters?.map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        );
        return _client.get(uri, headers: await _buildHeaders(headers));
      },
      retries: retries,
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> post(
    String path, {
    Map<String, String>? headers,
    dynamic body,
    int retries = 0,
  }) async {
    return _request(
      () async => _client.post(
        Uri.parse('${AppConfig.apiBaseUrl}$path'),
        headers: await _buildHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
      retries: retries,
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> put(
    String path, {
    Map<String, String>? headers,
    dynamic body,
    int retries = 0,
  }) async {
    return _request(
      () async => _client.put(
        Uri.parse('${AppConfig.apiBaseUrl}$path'),
        headers: await _buildHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
      retries: retries,
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> patch(
    String path, {
    Map<String, String>? headers,
    dynamic body,
    int retries = 0,
  }) async {
    return _request(
      () async => _client.patch(
        Uri.parse('${AppConfig.apiBaseUrl}$path'),
        headers: await _buildHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
      retries: retries,
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> delete(
    String path, {
    Map<String, String>? headers,
    int retries = 0,
  }) async {
    return _request(
      () async => _client.delete(
        Uri.parse('${AppConfig.apiBaseUrl}$path'),
        headers: await _buildHeaders(headers),
      ),
      retries: retries,
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> _request(
    Future<http.Response> Function() send, {
    int retries = 0,
  }) async {
    if (!await _hasConnection()) {
      throw const ApiException(
        statusCode: 0,
        message: 'No internet connection',
      );
    }

    try {
      final response = await send().timeout(AppConfig.apiTimeout);
      return _parseResponse(response);
    } on TimeoutException {
      if (retries < AppConfig.apiMaxRetries) {
        return _request(send, retries: retries + 1);
      }
      throw const ApiException(statusCode: 408, message: 'Request timed out');
    } on SocketException {
      throw const ApiException(
        statusCode: 0,
        message: 'Network connection failed',
      );
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(statusCode: 0, message: e.toString());
    }
  }

  ApiResponse<Map<String, dynamic>> _parseResponse(http.Response response) {
    Map<String, dynamic>? body;
    if (response.body.isNotEmpty) {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        body = decoded;
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return ApiResponse.success(
        body ?? {},
        statusCode: response.statusCode,
      );
    }

    final message = body?['message']?.toString() ??
        'Request failed with status ${response.statusCode}';

    throw ApiException(
      statusCode: response.statusCode,
      message: message,
      data: body,
    );
  }

  @override
  void onClose() {
    _client.close();
    super.onClose();
  }
}
