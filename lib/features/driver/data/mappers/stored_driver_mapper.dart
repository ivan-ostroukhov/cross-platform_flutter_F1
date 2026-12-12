import '../../domain/driver_model.dart';
import '../dto/stored_driver_dto.dart';

extension DriverModelStoredMapper on DriverModel {
  StoredDriverDto toStored() => StoredDriverDto(
    id: id,
    name: name,
    permanentNumber: permanentNumber,
    teamName: teamName,
    points: points,
    teammateId: teammateId,
    imageUrl: imageUrl,
  );
}

extension StoredDriverDtoMapper on StoredDriverDto {
  DriverModel toDomain() => DriverModel(
    id: id,
    name: name,
    permanentNumber: permanentNumber,
    teamName: teamName,
    points: points,
    teammateId: teammateId,
    imageUrl: imageUrl,
  );
}
