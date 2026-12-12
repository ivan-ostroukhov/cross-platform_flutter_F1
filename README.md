# F1 Drivers Catalog (ЛР №6 — Хранилище и адаптивность)

Учебное Flutter-приложение для просмотра таблицы пилотов Формулы-1 текущего сезона, подробной информации о каждом пилоте, сохранения настроек и избранного, офлайн-работы, экспорта данных и адаптивной двухколоночной раскладки.

## Источник данных
Данные загружаются из внешнего API: `https://api.jolpi.ca/ergast/f1/`

Запрашиваемые адреса (endpoints):
- `current/driverStandings.json` — список пилотов и очков текущего сезона
- `current/drivers/{driverId}/driverStandings.json` — подробная информация о конкретном пилоте

## Архитектура и слои

Цепочка слоёв:
`API-клиент / Локальный датасорс → репозиторий → Cubit → экран`

- **SettingsStorage** (`lib/common/settings/settings_storage.dart`): обёртка над `SharedPreferencesWithCache`, читает тему и язык в `main()` до `runApp` (без мигания темы на первом кадре).
- **DioClient** (`lib/common/network/dio_client.dart`): единственный источник базового URL, таймаутов и логирования.
- **LoadException** (`lib/common/network/load_exception.dart`): sealed-класс доменных исключений (`NetworkLoadException`, `TimeoutLoadException`, `ServerLoadException`, `NotFoundLoadException`, `MalformedResponseLoadException`).
- **DriverApi** (`lib/features/driver/data/api/driver_api.dart`): сетевые запросы, возвращающие DTO.
- **DTO** (`lib/features/driver/data/dto/`): `DriverDto` для сети (`createToJson: false`) и `StoredDriverDto` для локального хранилища (`createToJson: true`, `explicitToJson: true`).
- **Датасорсы** (`lib/features/driver/data/data_sources/`): `NetworkDriverDataSource` (сеть → `LoadException`) и `LocalDriverDataSource` (`SharedPreferencesAsync`).
- **Мапперы** (`lib/features/driver/data/mappers/`): преобразование между DTO и `DriverModel`.
- **Репозитории** (`lib/features/driver/data/`): `DriverRepository` (выбирает между сетью и кэшем, возвращает флаг `fromCache`) и `FavoritesRepository` (избранное и экспорт).
- **Экспорт** (`lib/common/platform/`): sealed-класс `ExportResult` и условный импорт (`package:web` в браузере, `path_provider` + `dart:io` на остальных платформах).
- **Адаптивность** (`lib/common/layout/`, `lib/common/navigation/app_router.dart`): `ShellRoute` в `go_router` с порогом ширины окна `MediaQuery.sizeOf(context).width >= 840`.

## Команды запуска

Установка зависимостей:
```bash
flutter pub get
```

Генерация кода локализации и DTO:
```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
```

### 1. Первый таргет — Браузер (Chrome)

Флаг `--web-port 8080` обязателен для сохранения `localStorage` между запусками.

```bash
flutter run -d chrome --web-port 8080
```

### 2. Второй таргет — Windows (Desktop)

Для сборки под Windows требуется Visual Studio с рабочей нагрузкой «Desktop development with C++».

```bash
flutter run -d windows
```
