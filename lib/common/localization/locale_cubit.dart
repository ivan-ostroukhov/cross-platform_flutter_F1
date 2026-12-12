import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._settings) : super(_settings.locale);

  final SettingsStorage _settings;

  void toggleLocale() {
    final next = state.languageCode == 'ru'
        ? const Locale('en')
        : const Locale('ru');
    emit(next);
    _settings.setLocale(next);
  }
}
