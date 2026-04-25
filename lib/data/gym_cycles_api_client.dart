import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/config/app_config.dart';
import 'models/generation_user_payload.dart';
import 'models/training_week.dart';

enum ProgramCycleKind { strength, hypertrophy }

final class GymCyclesApiException implements Exception {
  GymCyclesApiException(this.statusCode, this.body);

  final int statusCode;
  final String body;

  @override
  String toString() => 'GymCyclesApiException($statusCode): $body';
}

final class GymCyclesApiClient {
  GymCyclesApiClient({
    http.Client? httpClient,
    String? baseUrl,
  })  : _http = httpClient ?? http.Client(),
        _baseUrl = baseUrl ?? AppConfig.gymCyclesBaseUrl;

  final http.Client _http;
  final String _baseUrl;

  Uri _uri(String path) {
    final base = _baseUrl.endsWith('/') ? _baseUrl.substring(0, _baseUrl.length - 1) : _baseUrl;
    return Uri.parse('$base$path');
  }

  Future<List<TrainingWeek>> generateCycle(
    ProgramCycleKind kind,
    GenerationUserPayload user,
  ) async {
    final path = switch (kind) {
      ProgramCycleKind.strength => '/api/strength/cycle',
      ProgramCycleKind.hypertrophy => '/api/hypertrophy/cycle',
    };
    final response = await _http.post(
      _uri(path),
      headers: const {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw GymCyclesApiException(response.statusCode, response.body);
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException('Expected a JSON array of training weeks');
    }
    return decoded
        .map((e) => TrainingWeek.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  void close() {
    _http.close();
  }
}
