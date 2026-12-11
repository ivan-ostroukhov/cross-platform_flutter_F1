import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../common/network/load_exception.dart';
import '../api/driver_api.dart';
import '../dto/driver_dto.dart';
import 'driver_data_source.dart';

class NetworkDriverDataSource implements IDriverDataSource {
  final DriverApi _api;

  const NetworkDriverDataSource(this._api);

  @override
  Future<List<DriverStandingDto>> getDriverStandings({
    int limit = 30,
    int offset = 0,
  }) async {
    try {
      final response = await _api.getStandings(limit: limit, offset: offset);
      final lists = response.mrData.standingsTable.standingsLists;
      if (lists.isEmpty) return [];
      return lists.first.driverStandings;
    } on LoadException {
      rethrow;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on CheckedFromJsonException {
      throw const MalformedResponseLoadException();
    } on TypeError {
      throw const MalformedResponseLoadException();
    } on FormatException {
      throw const MalformedResponseLoadException();
    } catch (_) {
      throw const MalformedResponseLoadException();
    }
  }

  @override
  Future<DriverStandingDto> getDriverById(String id) async {
    try {
      final response = await _api.getDriverStandingById(id);
      final lists = response.mrData.standingsTable.standingsLists;
      if (lists.isEmpty || lists.first.driverStandings.isEmpty) {
        throw const NotFoundLoadException();
      }
      return lists.first.driverStandings.first;
    } on LoadException {
      rethrow;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on CheckedFromJsonException {
      throw const MalformedResponseLoadException();
    } on TypeError {
      throw const MalformedResponseLoadException();
    } on FormatException {
      throw const MalformedResponseLoadException();
    } catch (_) {
      throw const MalformedResponseLoadException();
    }
  }

  LoadException _mapDioException(DioException e) {
    if (e.response?.statusCode == 404) {
      return const NotFoundLoadException();
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return const TimeoutLoadException();
    }
    if (e.type == DioExceptionType.connectionError ||
        (e.type == DioExceptionType.unknown && e.response == null)) {
      return const NetworkLoadException();
    }
    return ServerLoadException(e.response?.statusCode);
  }
}
