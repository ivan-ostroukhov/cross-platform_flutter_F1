import '../../../common/platform/export_result.dart';
import 'driver_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<DriverModel>> getAll();

  Future<void> saveAll(List<DriverModel> items);

  Future<ExportResult> export(List<DriverModel> items);
}
