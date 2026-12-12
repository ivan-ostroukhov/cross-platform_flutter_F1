import 'driver_model.dart';

class DriversPageModel {
  const DriversPageModel({
    required this.items,
    required this.fromCache,
  });

  final List<DriverModel> items;
  final bool fromCache;
}
