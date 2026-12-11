import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:f1_app/common/localization/generated/app_localizations.dart';
import '../../../../common/navigation/app_router.dart';
import '../../../../common/platform/export_result.dart';
import '../../domain/driver_model.dart';
import '../bloc/favorites/favorites_cubit.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<FavoritesCubit, List<DriverModel>>(
      builder: (context, items) => Scaffold(
        appBar: AppBar(
          leading: context.canPop()
              ? BackButton(onPressed: () => context.pop())
              : null,
          title: Text(l10n.actionOpenFavorites),
          actions: [
            IconButton(
              onPressed: items.isEmpty ? null : () => _export(context),
              tooltip: l10n.actionExportFavorites,
              icon: const Icon(Icons.file_download),
            ),
          ],
        ),
        body: items.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    l10n.favoritesEmpty,
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final driver = items[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colorScheme.primary,
                        child: Text(
                          '#${driver.permanentNumber}',
                          style: TextStyle(color: colorScheme.onPrimary),
                        ),
                      ),
                      title: Text(driver.name),
                      subtitle: Text(driver.teamName),
                      trailing: Text('${driver.points} ${l10n.points}'),
                      onTap: () => context.push(AppRoutes.detail(driver.id)),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<FavoritesCubit>().export();
    final message = switch (result) {
      SavedTo(:final path) => l10n.exportSavedTo(path),
      Downloaded() => l10n.exportDownloaded,
      NotSupported() => l10n.exportNotSupported,
      ExportFailed(:final reason) => l10n.exportFailed(reason),
    };
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
