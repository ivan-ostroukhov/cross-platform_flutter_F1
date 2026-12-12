import 'driver_model.dart';
import 'drivers_page_model.dart';

abstract interface class IDriverRepository {
  Future<DriversPageModel> getDrivers({String? query});
  Future<DriverModel?> getDriverById(String id);
}
