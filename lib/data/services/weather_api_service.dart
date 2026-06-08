import 'package:dio/dio.dart';

/// Live weather snapshot for a geographic coordinate.
class WeatherSnapshot {
  const WeatherSnapshot({
    required this.condition,
    required this.temperatureCelsius,
    required this.weatherCode,
  });

  final String condition;
  final int temperatureCelsius;
  final int weatherCode;
}

/// Fetches current weather from Open-Meteo (no API key required).
class WeatherApiService {
  WeatherApiService({Dio? dio}) : _dio = dio ?? Dio();

  static const _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  final Dio _dio;

  Future<WeatherSnapshot> fetchCurrentWeather({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _baseUrl,
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'current': 'temperature_2m,weather_code',
        'timezone': 'auto',
      },
    );

    final data = response.data;
    if (data == null) {
      throw StateError('Weather API returned an empty response');
    }

    final current = data['current'] as Map<String, dynamic>?;
    if (current == null) {
      throw StateError('Weather API response is missing current conditions');
    }

    final temperature = (current['temperature_2m'] as num).round();
    final weatherCode = (current['weather_code'] as num).toInt();

    return WeatherSnapshot(
      condition: _conditionFromWeatherCode(weatherCode),
      temperatureCelsius: temperature,
      weatherCode: weatherCode,
    );
  }

  String _conditionFromWeatherCode(int code) {
    if (code == 0) return 'Clear';
    if (code <= 3) return 'Cloudy';
    if (code <= 48) return 'Foggy';
    if (code <= 67) return 'Rainy';
    if (code <= 77) return 'Snowy';
    if (code <= 82) return 'Showers';
    if (code <= 99) return 'Stormy';
    return 'Unknown';
  }
}

/// Estimates EV range impact from ambient temperature (°C).
int calculateRangeImpactKm(int temperatureCelsius) {
  if (temperatureCelsius >= 18 && temperatureCelsius <= 28) {
    return 0;
  }

  if (temperatureCelsius > 28) {
    final impact = (temperatureCelsius - 28) ~/ 2;
    return -impact.clamp(1, 15);
  }

  final impact = (18 - temperatureCelsius) ~/ 2;
  return -impact.clamp(1, 20);
}
