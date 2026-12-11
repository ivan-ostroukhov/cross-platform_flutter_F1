import '../../../common/platform/file_export.dart';
import '../domain/driver_model.dart';
import '../domain/i_favorites_repository.dart';
import 'data_sources/i_local_driver_data_source.dart';
import 'mappers/stored_driver_mapper.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalDriverDataSource _local;

  static const String _fileName = 'f1_favorites.csv';

  @override
  Future<List<DriverModel>> getAll() async => [
    for (final item in await _local.getFavorites()) item.toDomain(),
  ];

  @override
  Future<void> saveAll(List<DriverModel> items) =>
      _local.saveFavorites([for (final item in items) item.toStored()]);

  @override
  Future<ExportResult> export(List<DriverModel> items) {
    final lines = [
      'id,name,number,team,points',
      for (final item in items)
        '${item.id},"${item.name.replaceAll('"', '""')}",${item.permanentNumber},"${item.teamName.replaceAll('"', '""')}",${item.points}',
    ];
    return exportTextFile(_fileName, '${lines.join('\n')}\n');
  }
}
