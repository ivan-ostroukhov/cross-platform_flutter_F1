import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/i_driver_repository.dart';
import '../../../../../common/network/load_exception.dart';
import 'driver_list_state.dart';

class DriverListCubit extends Cubit<DriverListState> {
  final IDriverRepository _repository;
  String _lastQuery = '';

  DriverListCubit(this._repository) : super(const DriverListLoading());

  Future<void> loadDrivers() async {
    await search(_lastQuery);
  }

  Future<void> search(String query) async {
    _lastQuery = query;
    emit(const DriverListLoading());

    if (query.isNotEmpty) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (isClosed || query != _lastQuery) return;
    }

    try {
      final page = await _repository.getDrivers(query: query);
      if (isClosed || query != _lastQuery) return;

      if (page.items.isEmpty) {
        emit(DriverListNotFound(query));
      } else {
        emit(
          DriverListLoaded(
            drivers: page.items,
            query: query,
            isFromCache: page.fromCache,
          ),
        );
      }
    } on LoadException {
      if (isClosed || query != _lastQuery) return;
      emit(const DriverListError());
    }
  }
}
