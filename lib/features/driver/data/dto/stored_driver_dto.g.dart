// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_driver_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredDriverDto _$StoredDriverDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'StoredDriverDto',
      json,
      ($checkedConvert) {
        final val = StoredDriverDto(
          id: $checkedConvert('id', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          permanentNumber:
              $checkedConvert('permanentNumber', (v) => (v as num).toInt()),
          teamName: $checkedConvert('teamName', (v) => v as String),
          points: $checkedConvert('points', (v) => (v as num).toInt()),
          teammateId: $checkedConvert('teammateId', (v) => v as String),
          imageUrl: $checkedConvert('imageUrl', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$StoredDriverDtoToJson(StoredDriverDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'permanentNumber': instance.permanentNumber,
      'teamName': instance.teamName,
      'points': instance.points,
      'teammateId': instance.teammateId,
      'imageUrl': instance.imageUrl,
    };
