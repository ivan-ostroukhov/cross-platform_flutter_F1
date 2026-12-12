import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../dto/stored_driver_dto.dart';
import 'i_local_driver_data_source.dart';

final class LocalDriverDataSource implements ILocalDriverDataSource {
  LocalDriverDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const String _driversKey = 'drivers_list';
  static const String _favoritesKey = 'favorites';

  static String _detailKey(String id) => 'driver_detail_$id';

  @override
  Future<List<StoredDriverDto>?> getDrivers() => _readList(_driversKey);

  @override
  Future<void> saveDrivers(List<StoredDriverDto> items) =>
      _writeList(_driversKey, items);

  @override
  Future<StoredDriverDto?> getDriverById(String id) async {
    final json = await _prefs.getString(_detailKey(id));
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return StoredDriverDto.fromJson(map);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> saveDriverById(StoredDriverDto item) =>
      _prefs.setString(_detailKey(item.id), jsonEncode(item.toJson()));

  @override
  Future<List<StoredDriverDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredDriverDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredDriverDto>?> _readList(String key) async {
    final json = await _prefs.getString(key);
    if (json == null) return null;
    try {
      final list = jsonDecode(json) as List<dynamic>;
      return [
        for (final item in list)
          StoredDriverDto.fromJson(item as Map<String, dynamic>),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredDriverDto> items) => _prefs
      .setString(key, jsonEncode([for (final item in items) item.toJson()]));
}
