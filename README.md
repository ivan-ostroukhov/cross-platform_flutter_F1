# F1 Drivers Catalog (ЛР №3 — Сеть)

Учебное Flutter-приложение для просмотра таблицы пилотов Формулы-1 текущего сезона и подробной информации о каждом пилоте.

## Источник данных
Данные загружаются из внешнего API: `https://api.jolpi.ca/ergast/f1/`

Запрашиваемые адреса (endpoints):
- `current/driverStandings.json` — список пилотов и очков текущего сезона
- `current/drivers/{driverId}/driverStandings.json` — подробная информация о конкретном пилоте

## Архитектура и слои

Приложение построено по обязательной цепочке слоёв:
`API-клиент → датасорс → репозиторий → Cubit → экран`

- **DioClient** (`lib/common/network/dio_client.dart`): единственный источник базового URL, таймаутов и логирования.
- **LoadException** (`lib/common/network/load_exception.dart`): sealed-класс доменных исключений (`NetworkLoadException`, `ServerLoadException`, `NotFoundLoadException`, `MalformedResponseLoadException`).
- **API-клиент** (`lib/features/driver/data/api/driver_api.dart`): сетевые запросы, возвращающие DTO.
- **DTO** (`lib/features/driver/data/dto/driver_dto.dart`): сетевые модели с `@JsonSerializable` и `checked: true`.
- **Датасорс** (`lib/features/driver/data/data_sources/network_driver_data_source.dart`): перехватывает `DioException`, `CheckedFromJsonException` и `TypeError`, пробрасывая доменные `LoadException`.
- **Маппер** (`lib/features/driver/data/mappers/driver_mapper.dart`): преобразует DTO в доменную модель `DriverModel`.
- **Репозиторий** (`lib/features/driver/data/driver_repository.dart`): изолирует сетевой слой и предоставляет данные в Cubit.
- **Cubit / Bloc** (`lib/features/driver/presentation/bloc/`): управление состояниями экрана без зависимости от Dio или DTO.

## Команды запуска

Установка зависимостей:
```bash
flutter pub get
```

Генерация DTO-кода через build_runner:
```bash
dart run build_runner build --delete-conflicting-outputs
```

Запуск приложения в браузере:
```bash
flutter run -d chrome
```
