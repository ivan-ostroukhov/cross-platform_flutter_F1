import '../domain/driver_model.dart';
import '../domain/i_driver_repository.dart';
import 'dto/driver_dto.dart';
import 'data_sources/driver_data_source.dart';
import 'mappers/driver_mapper.dart';

class DriverRepository implements IDriverRepository {
  final IDriverDataSource _dataSource;

  const DriverRepository(this._dataSource);

  @override
  Future<List<DriverModel>> getDrivers({String? query}) async {
    final dtos = await _dataSource.getDriverStandings();
    final drivers = dtos.toDomainList();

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
    final results = await Future.wait([
      _dataSource.getDriverById(id),
      _dataSource.getDriverStandings(),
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

    return specificDto.toDomain(teammateId: teammateId);
  }
}
