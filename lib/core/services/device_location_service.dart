import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

/// Resolved coordinates and city name from the current device.
class DeviceLocation {
  const DeviceLocation({
    required this.latitude,
    required this.longitude,
    this.city,
  });

  final double latitude;
  final double longitude;
  final String? city;
}

/// Reads the device's current GPS location and reverse-geocodes the city name.
class DeviceLocationService {
  Future<DeviceLocation?> getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 8),
        ),
      );

      final city = await _resolveCityName(
        latitude: position.latitude,
        longitude: position.longitude,
      );

      return DeviceLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        city: city,
      );
    } catch (_) {
      return null;
    }
  }

  Future<String?> _resolveCityName({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isEmpty) return null;

      final placemark = placemarks.first;
      if (placemark.locality != null && placemark.locality!.isNotEmpty) {
        return placemark.locality;
      }
      if (placemark.subAdministrativeArea != null &&
          placemark.subAdministrativeArea!.isNotEmpty) {
        return placemark.subAdministrativeArea;
      }
      return placemark.administrativeArea;
    } catch (_) {
      return null;
    }
  }
}
