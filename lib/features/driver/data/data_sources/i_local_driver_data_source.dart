import '../dto/stored_driver_dto.dart';

abstract interface class ILocalDriverDataSource {
  Future<List<StoredDriverDto>?> getDrivers();

  Future<void> saveDrivers(List<StoredDriverDto> items);

  Future<StoredDriverDto?> getDriverById(String id);

  Future<void> saveDriverById(StoredDriverDto item);

  Future<List<StoredDriverDto>> getFavorites();

  Future<void> saveFavorites(List<StoredDriverDto> items);
}
