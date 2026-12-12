import '../../../common/network/load_exception.dart';
import '../domain/driver_model.dart';
import '../domain/drivers_page_model.dart';
import '../domain/i_driver_repository.dart';
import 'data_sources/driver_data_source.dart';
import 'data_sources/i_local_driver_data_source.dart';
import 'dto/driver_dto.dart';
import 'mappers/driver_mapper.dart';
import 'mappers/stored_driver_mapper.dart';

class DriverRepository implements IDriverRepository {
  final IDriverDataSource _network;
  final ILocalDriverDataSource _local;

  const DriverRepository(this._network, this._local);

  @override
  Future<DriversPageModel> getDrivers({String? query}) async {
    try {
      final dtos = await _network.getDriverStandings();
      final drivers = dtos.toDomainList();
      await _local.saveDrivers([for (final d in drivers) d.toStored()]);
      return DriversPageModel(
        items: _filter(drivers, query),
        fromCache: false,
      );
    } on LoadException catch (error) {
      if (error is! NetworkLoadException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cached = await _local.getDrivers();
      if (cached == null) rethrow;
      final drivers = [for (final item in cached) item.toDomain()];
      return DriversPageModel(
        items: _filter(drivers, query),
        fromCache: true,
      );
    }
  }

  List<DriverModel> _filter(List<DriverModel> drivers, String? query) {
    if (query == null || query.trim().isEmpty) {
      return drivers;
    }
    final q = query.trim().toLowerCase();
    return drivers
        .where((d) =>
            d.name.toLowerCase().contains(q) ||
            d.teamName.toLowerCase().contains(q))
        .toList();
  }

  @override
  Future<DriverModel?> getDriverById(String id) async {
    try {
      final results = await Future.wait([
        _network.getDriverById(id),
        _network.getDriverStandings(),
      ]);

      final specificDto = results[0] as DriverStandingDto;
      final standingsDtos = results[1] as List<DriverStandingDto>;

      final teamId = specificDto.constructors.isNotEmpty
          ? specificDto.constructors.first.constructorId
          : '';

      final teammate = standingsDtos.where((other) =>
          other.driver.driverId != specificDto.driver.driverId &&
          other.constructors.isNotEmpty &&
          other.constructors.first.constructorId == teamId).firstOrNull;

      final teammateId = teammate?.driver.driverId ?? specificDto.driver.driverId;
      final driver = specificDto.toDomain(teammateId: teammateId);
      await _local.saveDriverById(driver.toStored());
      return driver;
    } on LoadException catch (error) {
      if (error is! NetworkLoadException && error is! TimeoutLoadException) {
        rethrow;
      }
      final detail = await _local.getDriverById(id);
      if (detail != null) return detail.toDomain();
      final favorites = await _local.getFavorites();
      for (final fav in favorites) {
        if (fav.id == id) return fav.toDomain();
      }
      final cachedList = await _local.getDrivers();
      if (cachedList != null) {
        for (final item in cachedList) {
          if (item.id == id) return item.toDomain();
        }
      }
      rethrow;
    }
  }
}
