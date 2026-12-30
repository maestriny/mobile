import 'dart:async';

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import 'models.dart';

const _positionTimeout = Duration(seconds: 15);

Future<Place>? _pendingLocation;

// the permission can only be requested once at a time
Future<Place> locateDevice() => _pendingLocation ??= _locateDevice()
    .whenComplete(() => _pendingLocation = null);

Future<Place> _locateDevice() async {
  final position = await _currentPosition();
  final address = await _findAddress(position);
  final city = address?.locality ?? '';
  return Place(
    name: city.isNotEmpty
        ? city
        : '${position.latitude.toStringAsFixed(4)}, '
              '${position.longitude.toStringAsFixed(4)}',
    region: address?.administrativeArea,
    country: address?.country,
    latitude: position.latitude,
    longitude: position.longitude,
  );
}

Future<Position> _currentPosition() async {
  try {
    if (await Geolocator.checkPermission() == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    return await Geolocator.getCurrentPosition(
      // the native gps needs no google location accuracy dialog
      locationSettings: AndroidSettings(
        forceLocationManager: true,
        timeLimit: _positionTimeout,
      ),
    );
  } on Exception catch (e) {
    throw e is TimeoutException || e is PositionUpdateException
        ? WeatherError.position
        : WeatherError.location;
  }
}

// the coordinates are enough to get the weather when no address is found
Future<Placemark?> _findAddress(Position position) async {
  try {
    final addresses = await Geocoding().placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );
    return addresses.firstOrNull;
  } on Exception {
    return null;
  }
}
