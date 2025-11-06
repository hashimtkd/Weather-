import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:wethere_app/service/api_service.dart';

class LocationService {
  Position? currentPosition;
  Placemark? place;

  Future<void> getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Geolocator.openLocationSettings();
      print('location not enabled');
      currentPosition = null;
      return;
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        currentPosition = null;
      }

      if (permission == LocationPermission.deniedForever) {
        currentPosition = null;
        return;
      }
    }

    currentPosition = await Geolocator.getCurrentPosition();
    await getPlace();
    if (place != null &&
        place!.locality != null &&
        place!.locality!.isNotEmpty) {
      await fetchWetherData(place!.locality!);
    }
    print(
      'Latitude=  ${currentPosition!.latitude}\nLongitude=${currentPosition!.longitude}',
    );
  }

  Future<void> getPlace() async {
    List<Placemark> placeMarks = await placemarkFromCoordinates(
      currentPosition!.latitude,
      currentPosition!.longitude,
    );
    print(placeMarks);
    if (placeMarks.isNotEmpty) {
      place = placeMarks.first;
    }
  }
}
