import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class RServiceException implements Exception {
  const RServiceException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => 'RServiceException($statusCode): $message';
}

class RService {
  RService({
    Uri? baseUrl,
    http.Client? httpClient,
    Duration timeout = const Duration(seconds: 15),
  })  : _baseUrl = baseUrl ?? Uri.parse(_defaultBaseUrl()),
        _client = httpClient ?? http.Client(),
        _timeout = timeout;

  static String _defaultBaseUrl() =>
      Platform.environment['R_SERVICE_URL'] ?? 'http://localhost:8100';

  final Uri _baseUrl;
  final http.Client _client;
  final Duration _timeout;

  Future<Map<String, dynamic>> _get(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = _baseUrl.replace(
      path: path,
      queryParameters: query,
    );
    http.Response res;
    try {
      res = await _client.get(uri).timeout(_timeout);
    } catch (e) {
      throw RServiceException('Appel R indisponible: $e');
    }
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode >= 400) {
      final err = body['error'] ?? body.toString();
      throw RServiceException('$err', statusCode: res.statusCode);
    }
    return body;
  }

  static double _firstDouble(Object? value) {
    if (value is List && value.isNotEmpty) {
      return (value.first as num).toDouble();
    }
    if (value is num) return value.toDouble();
    throw const RServiceException('Format inattendu côté R (double manquant)');
  }

  static String _firstString(Object? value) {
    if (value is List && value.isNotEmpty) return value.first as String;
    if (value is String) return value;
    throw const RServiceException('Format inattendu côté R (string manquant)');
  }

  Future<SexRatioResult> predictSexRatio({
    required double temperatureCelsius,
    required String species,
    required String rmu,
  }) async {
    final body = await _get('/sex-ratio', query: {
      'temperature': temperatureCelsius.toString(),
      'species': species,
      'rmu': rmu,
    });
    return SexRatioResult(
      temperatureCelsius: _firstDouble(body['temperature']),
      species: _firstString(body['species']),
      rmu: _firstString(body['rmu']),
      maleFrequency: _firstDouble(body['maleFrequency']),
      maleFrequencyLow: _firstDouble(body['low']),
      maleFrequencyHigh: _firstDouble(body['high']),
    );
  }

  Future<PivotResult> getPivot({
    required String species,
    required String rmu,
    double l = 0.05,
  }) async {
    final body = await _get('/pivot', query: {
      'species': species,
      'rmu': rmu,
      'l': l.toString(),
    });
    return PivotResult(
      species: _firstString(body['species']),
      rmu: _firstString(body['rmu']),
      pivotCelsius: _firstDouble(body['pivot']),
      trtCelsius: _firstDouble(body['trt']),
      trtLowCelsius: _firstDouble(body['trtLow']),
      trtHighCelsius: _firstDouble(body['trtHigh']),
    );
  }

  Future<HealthResult> health() async {
    final body = await _get('/health');
    return HealthResult(
      status: _firstString(body['status']),
      embryogrowthVersion: _firstString(body['embryogrowth']),
      rVersion: _firstString(body['r']),
    );
  }

  void close() => _client.close();
}

class SexRatioResult {
  const SexRatioResult({
    required this.temperatureCelsius,
    required this.species,
    required this.rmu,
    required this.maleFrequency,
    required this.maleFrequencyLow,
    required this.maleFrequencyHigh,
  });

  final double temperatureCelsius;
  final String species;
  final String rmu;
  final double maleFrequency;
  final double maleFrequencyLow;
  final double maleFrequencyHigh;
}

class PivotResult {
  const PivotResult({
    required this.species,
    required this.rmu,
    required this.pivotCelsius,
    required this.trtCelsius,
    required this.trtLowCelsius,
    required this.trtHighCelsius,
  });

  final String species;
  final String rmu;
  final double pivotCelsius;
  final double trtCelsius;
  final double trtLowCelsius;
  final double trtHighCelsius;
}

class HealthResult {
  const HealthResult({
    required this.status,
    required this.embryogrowthVersion,
    required this.rVersion,
  });

  final String status;
  final String embryogrowthVersion;
  final String rVersion;
}
