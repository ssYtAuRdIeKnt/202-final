import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import 'models/generation_user_payload.dart';
import 'models/training_week.dart';

/// Which Spring endpoint to hit (`MesocycleController` in GymCycles).
enum ProgramCycleKind { strength, hypertrophy }

/// Thrown when the HTTP status is not 2xx; keeps the body for debugging.
final class GymCyclesApiException implements Exception {
  GymCyclesApiException(this.statusCode, this.body);

  final int statusCode;
  final String body;

  @override
  String toString() => 'GymCyclesApiException($statusCode): $body';
}

/// Thin HTTP adapter for the GymCycles Spring Boot API.
///
/// Endpoints (same contract as the React app’s `fetch` calls):
/// - `POST /api/strength/cycle`
/// - `POST /api/hypertrophy/cycle`
///
/// JSON body must satisfy the `User` JPA entity (see backend `User.java`).
/// Base URL comes from [AppConfig] (local by default); override with `--dart-define=GYM_CYCLES_BASE=...`.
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

  /// POSTs [user] as JSON and parses the JSON array of [TrainingWeek] objects.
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
