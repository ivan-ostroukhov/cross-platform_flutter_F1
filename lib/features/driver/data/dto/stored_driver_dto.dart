import 'package:json_annotation/json_annotation.dart';

part 'stored_driver_dto.g.dart';

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredDriverDto {
  const StoredDriverDto({
    required this.id,
    required this.name,
    required this.permanentNumber,
    required this.teamName,
    required this.points,
    required this.teammateId,
    required this.imageUrl,
  });

  factory StoredDriverDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDriverDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredDriverDtoToJson(this);

  final String id;
  final String name;
  final int permanentNumber;
  final String teamName;
  final int points;
  final String teammateId;
  final String imageUrl;
}
