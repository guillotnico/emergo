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

  Future<Map<String, dynamic>> _postJson(
    String path,
    Map<String, dynamic> payload, {
    Duration? timeout,
  }) async {
    final uri = _baseUrl.replace(path: path);
    http.Response res;
    try {
      res = await _client
          .post(uri,
              headers: {'content-type': 'application/json'},
              body: jsonEncode(payload))
          .timeout(timeout ?? _timeout);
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

  static int _firstInt(Object? value) {
    if (value is List && value.isNotEmpty) {
      return (value.first as num).toInt();
    }
    if (value is num) return value.toInt();
    throw const RServiceException('Format inattendu côté R (int manquant)');
  }

  static double? _firstDoubleOrNull(Object? value) {
    if (value == null) return null;
    if (value is List) {
      if (value.isEmpty) return null;
      return _firstDoubleOrNull(value.first);
    }
    if (value is num) return value.toDouble();
    if (value is String) {
      // R sérialise souvent NA et NaN en chaîne JSON plutôt qu'en null.
      if (value.isEmpty || value == 'NA' || value == 'NaN') return null;
      return double.tryParse(value);
    }
    return null;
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

  Future<HatchingSuccessResult> predictHatchingSuccess({
    required double temperatureCelsius,
    required String species,
  }) async {
    final body = await _get('/hatching-success', query: {
      'temperature': temperatureCelsius.toString(),
      'species': species,
    });
    return HatchingSuccessResult(
      temperatureCelsius: _firstDouble(body['temperature']),
      species: _firstString(body['species']),
      hatchingSuccess: _firstDouble(body['hatchingSuccess']),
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

  Future<SeasonSimulationResult> simulateSeason({
    required List<({int minutesFromStart, double temperatureCelsius})> readings,
    required String species,
    required String rmu,
    int skipHours = 48,
  }) async {
    final payload = <String, dynamic>{
      'species': species,
      'rmu': rmu,
      'skipHours': skipHours,
      'readings': [
        for (final r in readings)
          {
            'minutesFromStart': r.minutesFromStart,
            'temperatureCelsius': r.temperatureCelsius,
          }
      ],
    };
    final body = await _postJson(
      '/season/simulate',
      payload,
      timeout: const Duration(minutes: 3),
    );
    final pointsJson = body['points'];
    if (pointsJson is! List) {
      throw const RServiceException('Format inattendu côté R (points manquants)');
    }
    final points = <SeasonPointResult>[];
    for (final p in pointsJson) {
      final m = p as Map<String, dynamic>;
      points.add(
        SeasonPointResult(
          layingMinuteFromStart: _firstDouble(m['layingMinuteFromStart']),
          incubationLengthMinutes:
              _firstDoubleOrNull(m['incubationLengthMinutes']),
          tspTemperatureCelsius: _firstDoubleOrNull(m['tspTemperatureCelsius']),
          maleFrequency: _firstDoubleOrNull(m['maleFrequency']),
        ),
      );
    }
    return SeasonSimulationResult(
      species: _firstString(body['species']),
      rmu: _firstString(body['rmu']),
      skipHours: _firstInt(body['skipHours']),
      inputPoints: _firstInt(body['inputPoints']),
      pointCount: _firstInt(body['pointCount']),
      points: points,
    );
  }

  Future<NestAnalysisResult> analyzeNest({
    required String nestId,
    required List<({int minutesSinceLaying, double temperatureCelsius})>
        readings,
    required String species,
    required String rmu,
  }) async {
    final payload = <String, dynamic>{
      'nestId': nestId,
      'species': species,
      'rmu': rmu,
      'readings': [
        for (final r in readings)
          {
            'minutesSinceLaying': r.minutesSinceLaying,
            'temperatureCelsius': r.temperatureCelsius,
          }
      ],
    };
    final body = await _postJson(
      '/nest/stats',
      payload,
      timeout: const Duration(seconds: 60),
    );
    return NestAnalysisResult(
      nestId: _firstString(body['nestId']),
      species: _firstString(body['species']),
      rmu: _firstString(body['rmu']),
      readingCount: _firstInt(body['readingCount']),
      incubationLengthMinutes: _firstDouble(body['incubationLengthMinutes']),
      tspBeginMinutes: _firstDouble(body['tspBeginMinutes']),
      tspEndMinutes: _firstDouble(body['tspEndMinutes']),
      tspLengthMinutes: _firstDouble(body['tspLengthMinutes']),
      tspMeanTemperatureCelsius:
          _firstDouble(body['tspMeanTemperatureCelsius']),
      tspGrowthWeightedTempCelsius:
          _firstDouble(body['tspGrowthWeightedTempCelsius']),
      maxTemperatureCelsius: _firstDouble(body['maxTemperatureCelsius']),
      maleFrequency: _firstDoubleOrNull(body['maleFrequency']),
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

class HatchingSuccessResult {
  const HatchingSuccessResult({
    required this.temperatureCelsius,
    required this.species,
    required this.hatchingSuccess,
  });

  final double temperatureCelsius;
  final String species;
  final double hatchingSuccess;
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

class SeasonPointResult {
  const SeasonPointResult({
    required this.layingMinuteFromStart,
    required this.incubationLengthMinutes,
    required this.tspTemperatureCelsius,
    required this.maleFrequency,
  });

  final double layingMinuteFromStart;
  final double? incubationLengthMinutes;
  final double? tspTemperatureCelsius;
  final double? maleFrequency;
}

class SeasonSimulationResult {
  const SeasonSimulationResult({
    required this.species,
    required this.rmu,
    required this.skipHours,
    required this.inputPoints,
    required this.pointCount,
    required this.points,
  });

  final String species;
  final String rmu;
  final int skipHours;
  final int inputPoints;
  final int pointCount;
  final List<SeasonPointResult> points;
}

class NestAnalysisResult {
  const NestAnalysisResult({
    required this.nestId,
    required this.species,
    required this.rmu,
    required this.readingCount,
    required this.incubationLengthMinutes,
    required this.tspBeginMinutes,
    required this.tspEndMinutes,
    required this.tspLengthMinutes,
    required this.tspMeanTemperatureCelsius,
    required this.tspGrowthWeightedTempCelsius,
    required this.maxTemperatureCelsius,
    required this.maleFrequency,
  });

  final String nestId;
  final String species;
  final String rmu;
  final int readingCount;
  final double incubationLengthMinutes;
  final double tspBeginMinutes;
  final double tspEndMinutes;
  final double tspLengthMinutes;
  final double tspMeanTemperatureCelsius;
  final double tspGrowthWeightedTempCelsius;
  final double maxTemperatureCelsius;
  final double? maleFrequency;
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
