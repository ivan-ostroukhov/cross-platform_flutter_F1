// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Formula 1 Hub';

  @override
  String get searchPlaceholder => 'Search driver or team...';

  @override
  String get points => 'PTS';

  @override
  String get teammate => 'Teammate';

  @override
  String get viewTeammate => 'View teammate profile';

  @override
  String get notFoundTitle => 'No drivers found';

  @override
  String get notFoundSubtitle => 'Try another query';

  @override
  String get errorLoading => 'Failed to load data from network';

  @override
  String get retry => 'Retry';

  @override
  String get actionOpenFavorites => 'Favorites';

  @override
  String get actionAddFavorite => 'Add to favorites';

  @override
  String get actionRemoveFavorite => 'Remove from favorites';

  @override
  String get favoritesEmpty =>
      'No favorites yet. Tap the star on a driver page';

  @override
  String get cacheBanner => 'No connection. Showing saved data';

  @override
  String get selectRecordHint => 'Select a driver from the list';

  @override
  String get actionExportFavorites => 'Export favorites';

  @override
  String exportSavedTo(String path) {
    return 'File saved: $path';
  }

  @override
  String get exportDownloaded => 'File handed to the browser, check Downloads';

  @override
  String get exportNotSupported =>
      'File export is not available on this platform';

  @override
  String exportFailed(String reason) {
    return 'Could not save the file: $reason';
  }
}
