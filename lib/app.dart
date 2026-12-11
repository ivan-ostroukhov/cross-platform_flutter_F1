import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:f1_app/common/localization/generated/app_localizations.dart';
import 'common/localization/locale_cubit.dart';
import 'common/navigation/app_router.dart';
import 'common/network/dio_client.dart';
import 'common/settings/settings_storage.dart';
import 'common/theme/app_theme.dart';
import 'common/theme/theme_cubit.dart';
import 'features/driver/data/api/driver_api.dart';
import 'features/driver/data/data_sources/local_driver_data_source.dart';
import 'features/driver/data/data_sources/network_driver_data_source.dart';
import 'features/driver/data/driver_repository.dart';
import 'features/driver/data/favorites_repository.dart';
import 'features/driver/domain/i_driver_repository.dart';
import 'features/driver/domain/i_favorites_repository.dart';
import 'features/driver/presentation/bloc/favorites/favorites_cubit.dart';
import 'features/driver/presentation/bloc/list/driver_list_cubit.dart';

class F1App extends StatelessWidget {
  const F1App({required this.settings, super.key});

  final SettingsStorage settings;

  @override
  Widget build(BuildContext context) {
    final localDataSource = LocalDriverDataSource(SharedPreferencesAsync());

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SettingsStorage>.value(value: settings),
        RepositoryProvider<IDriverRepository>(
          create: (_) {
            final dio = DioClient.create();
            final api = DriverApi(dio);
            final networkDataSource = NetworkDriverDataSource(api);
            return DriverRepository(networkDataSource, localDataSource);
          },
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (_) => FavoritesRepository(localDataSource),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) =>
                DriverListCubit(ctx.read<IDriverRepository>())..loadDrivers(),
          ),
          BlocProvider(
            create: (ctx) =>
                FavoritesCubit(ctx.read<IFavoritesRepository>())..load(),
          ),
          BlocProvider(
            create: (ctx) => ThemeCubit(ctx.read<SettingsStorage>()),
          ),
          BlocProvider(
            create: (ctx) => LocaleCubit(ctx.read<SettingsStorage>()),
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return BlocBuilder<LocaleCubit, Locale>(
              builder: (context, locale) {
                return MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  routerConfig: appRouter,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: themeMode,
                  locale: locale,
                  localizationsDelegates: AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
