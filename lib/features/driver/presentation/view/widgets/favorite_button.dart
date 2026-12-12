import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:f1_app/common/localization/generated/app_localizations.dart';
import '../../../domain/driver_model.dart';
import '../../bloc/favorites/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.driver});

  final DriverModel driver;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selected = context.watch<FavoritesCubit>().contains(driver.id);
    return IconButton(
      onPressed: () => context.read<FavoritesCubit>().toggle(driver),
      tooltip: selected ? l10n.actionRemoveFavorite : l10n.actionAddFavorite,
      icon: Icon(selected ? Icons.star : Icons.star_border),
    );
  }
}
