import 'package:zvolta_flutter/core/services/device_location_service.dart';
import 'package:zvolta_flutter/data/models/home_dashboard_model.dart';
import 'package:zvolta_flutter/data/models/recent_charge_model.dart';
import 'package:zvolta_flutter/data/services/weather_api_service.dart';

/// Local data source for home dashboard content.
/// Replace charge history with remote API when backend is available.
abstract class HomeLocalDataSource {
  Future<HomeDashboardModel> getHomeDashboard();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  HomeLocalDataSourceImpl({
    required DeviceLocationService locationService,
    required WeatherApiService weatherApiService,
  })  : _locationService = locationService,
        _weatherApiService = weatherApiService;

  final DeviceLocationService _locationService;
  final WeatherApiService _weatherApiService;

  static const _fallbackWeather = _LiveWeatherData(
    condition: 'Unavailable',
    temperatureCelsius: 0,
    city: 'Location unavailable',
    rangeImpactKm: 0,
  );

  @override
  Future<HomeDashboardModel> getHomeDashboard() async {
    final weatherFuture = _fetchLiveWeather();

    await Future<void>.delayed(const Duration(milliseconds: 400));

    final weather = await weatherFuture;

    return HomeDashboardModel(
      lastChargeKwh: 0.46,
      lastChargeTimeAgo: '2 days ago',
      co2ReducedKg: 285,
      weatherCondition: weather.condition,
      temperatureCelsius: weather.temperatureCelsius,
      city: weather.city,
      rangeImpactKm: weather.rangeImpactKm,
      recentCharges: const [
        RecentChargeModel(
          stationName: 'Vlektra Station 1',
          timeAgo: '2 days ago',
          costPerUnitPkr: 0,
          totalCostPkr: 0,
          energyKwh: 0.46,
        ),
        RecentChargeModel(
          stationName: 'Vlektra Station 2',
          timeAgo: '1 week ago',
          costPerUnitPkr: 50,
          totalCostPkr: 1,
          energyKwh: 0.12,
        ),
      ],
    );
  }

  Future<_LiveWeatherData> _fetchLiveWeather() async {
    try {
      final location = await _locationService.getCurrentLocation();
      if (location == null) return _fallbackWeather;

      final snapshot = await _weatherApiService.fetchCurrentWeather(
        latitude: location.latitude,
        longitude: location.longitude,
      );

      return _LiveWeatherData(
        condition: snapshot.condition,
        temperatureCelsius: snapshot.temperatureCelsius,
        city: location.city ?? 'Current location',
        rangeImpactKm: calculateRangeImpactKm(snapshot.temperatureCelsius),
      );
    } catch (_) {
      return _fallbackWeather;
    }
  }
}

class _LiveWeatherData {
  const _LiveWeatherData({
    required this.condition,
    required this.temperatureCelsius,
    required this.city,
    required this.rangeImpactKm,
  });

  final String condition;
  final int temperatureCelsius;
  final String city;
  final int rangeImpactKm;
}
