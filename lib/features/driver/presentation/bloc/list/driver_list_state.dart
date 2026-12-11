import '../../../domain/driver_model.dart';

sealed class DriverListState {
  const DriverListState();
}

final class DriverListLoading extends DriverListState {
  const DriverListLoading();
}

final class DriverListLoaded extends DriverListState {
  final List<DriverModel> drivers;
  final String query;
  final bool isFromCache;

  const DriverListLoaded({
    required this.drivers,
    this.query = '',
    this.isFromCache = false,
  });
}

final class DriverListNotFound extends DriverListState {
  final String query;
  const DriverListNotFound(this.query);
}

final class DriverListError extends DriverListState {
  const DriverListError();
}
