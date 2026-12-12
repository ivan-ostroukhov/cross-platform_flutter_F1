// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErgastStandingsResponseDto _$ErgastStandingsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      'ErgastStandingsResponseDto',
      json,
      ($checkedConvert) {
        final val = ErgastStandingsResponseDto(
          mrData: $checkedConvert(
              'MRData', (v) => MrDataDto.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'mrData': 'MRData'},
    );

MrDataDto _$MrDataDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
      'MrDataDto',
      json,
      ($checkedConvert) {
        final val = MrDataDto(
          standingsTable: $checkedConvert('StandingsTable',
              (v) => StandingsTableDto.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'standingsTable': 'StandingsTable'},
    );

StandingsTableDto _$StandingsTableDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'StandingsTableDto',
      json,
      ($checkedConvert) {
        final val = StandingsTableDto(
          standingsLists: $checkedConvert(
              'StandingsLists',
              (v) => (v as List<dynamic>)
                  .map((e) =>
                      StandingsListDto.fromJson(e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
      fieldKeyMap: const {'standingsLists': 'StandingsLists'},
    );

StandingsListDto _$StandingsListDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'StandingsListDto',
      json,
      ($checkedConvert) {
        final val = StandingsListDto(
          driverStandings: $checkedConvert(
              'DriverStandings',
              (v) => (v as List<dynamic>)
                  .map((e) =>
                      DriverStandingDto.fromJson(e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
      fieldKeyMap: const {'driverStandings': 'DriverStandings'},
    );

DriverStandingDto _$DriverStandingDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DriverStandingDto',
      json,
      ($checkedConvert) {
        final val = DriverStandingDto(
          points: $checkedConvert('points', (v) => v as String),
          driver: $checkedConvert('Driver',
              (v) => DriverInfoDto.fromJson(v as Map<String, dynamic>)),
          constructors: $checkedConvert(
              'Constructors',
              (v) => (v as List<dynamic>)
                  .map(
                      (e) => ConstructorDto.fromJson(e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
      fieldKeyMap: const {'driver': 'Driver', 'constructors': 'Constructors'},
    );

DriverInfoDto _$DriverInfoDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DriverInfoDto',
      json,
      ($checkedConvert) {
        final val = DriverInfoDto(
          driverId: $checkedConvert('driverId', (v) => v as String),
          permanentNumber:
              $checkedConvert('permanentNumber', (v) => v as String?),
          givenName: $checkedConvert('givenName', (v) => v as String?),
          familyName: $checkedConvert('familyName', (v) => v as String?),
          nationality: $checkedConvert('nationality', (v) => v as String?),
        );
        return val;
      },
    );

ConstructorDto _$ConstructorDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ConstructorDto',
      json,
      ($checkedConvert) {
        final val = ConstructorDto(
          constructorId: $checkedConvert('constructorId', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
    );
