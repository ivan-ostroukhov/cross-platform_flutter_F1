// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Формула 1';

  @override
  String get searchPlaceholder => 'Поиск пилота или команды...';

  @override
  String get points => 'Очков';

  @override
  String get teammate => 'Напарник';

  @override
  String get viewTeammate => 'Перейти к напарнику';

  @override
  String get notFoundTitle => 'Пилоты не найдены';

  @override
  String get notFoundSubtitle => 'Попробуйте изменить запрос';

  @override
  String get errorLoading => 'Ошибка загрузки данных из сети';

  @override
  String get retry => 'Повторить';

  @override
  String get actionOpenFavorites => 'Избранное';

  @override
  String get actionAddFavorite => 'Добавить в избранное';

  @override
  String get actionRemoveFavorite => 'Убрать из избранного';

  @override
  String get favoritesEmpty =>
      'В избранном пока пусто. Нажмите звезду на странице пилота';

  @override
  String get cacheBanner => 'Нет связи с сервером. Показаны сохранённые данные';

  @override
  String get selectRecordHint => 'Выберите пилота в списке';

  @override
  String get actionExportFavorites => 'Экспортировать избранное';

  @override
  String exportSavedTo(String path) {
    return 'Файл сохранён: $path';
  }

  @override
  String get exportDownloaded => 'Файл отдан браузеру, он в загрузках';

  @override
  String get exportNotSupported => 'На этой платформе экспорт файла недоступен';

  @override
  String exportFailed(String reason) {
    return 'Не удалось сохранить файл: $reason';
  }
}
