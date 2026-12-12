import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../common/platform/export_result.dart';
import '../../../domain/driver_model.dart';
import '../../../domain/i_favorites_repository.dart';

class FavoritesCubit extends Cubit<List<DriverModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void> load() async {
    final items = await _repository.getAll();
    if (!isClosed) emit(items);
  }

  bool contains(String id) => state.any((item) => item.id == id);

  Future<void> toggle(DriverModel driver) async {
    final next = contains(driver.id)
        ? [
            for (final item in state)
              if (item.id != driver.id) item,
          ]
        : [...state, driver];
    emit(next);
    await _repository.saveAll(next);
  }

  Future<ExportResult> export() => _repository.export(state);
}
