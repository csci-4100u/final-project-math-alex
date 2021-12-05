import 'package:flutter/cupertino.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:park_share/Parking_map/parking_location.dart';

class ProviderHelper with ChangeNotifier {
  ParkingLocation _currentParkingLocation = ParkingLocation(
    "Founders Lot 1",
    "2000 Simcoe St N, Oshawa, ON L1H 7K4, Canada",
    LatLng(43.9452, -78.8951),
    "images/founders1.png",
  );
  String? _title;
  String? get getTitle {
    return _title;
  }

  set setTiltle(String title) {
    _title = title;
  }

  ParkingLocation get getCurrentParkingLocation {
    return _currentParkingLocation;
  }

  set setCurrentParkingLocation(ParkingLocation parkingLocation) {
    _currentParkingLocation = parkingLocation;
    notifyListeners();
  }
}
