import 'package:geolocator/geolocator.dart';
import '../../../../core/services/Locatoin/geolocation.dart';

abstract class LocationDataSource {
  Future<Position> getCurrentPosition();
  Future<String> getFullAddress(Position position);
}

class LocationDataSourceImpl implements LocationDataSource {
  @override
  Future<Position> getCurrentPosition() async {
    return await Geolocation.getCurrentPosition();
  }

  @override
  Future<String> getFullAddress(Position position) async {
    return await Geolocation.getFullAddress(position);
  }
}
