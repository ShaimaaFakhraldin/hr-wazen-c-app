import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:hr_wazen/shared/buttons/primary_button.dart';

class ThemeSelectionView extends StatefulWidget {
  const ThemeSelectionView({super.key});

  @override
  State<ThemeSelectionView> createState() => _ThemeSelectionViewState();
}

class _ThemeSelectionViewState extends State<ThemeSelectionView> {
  late ThemeMode currentMode;

  @override
  void initState() {
    super.initState();
    currentMode = context.read<ThemeCubit>().state;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...ThemeMode.values.map((e) {
          final isSelected = currentMode == e;
          return ListTile(
            selected: isSelected,
            leading: _buildIcon(e),
            title: Text(_getTitle(e)),
            contentPadding: EdgeInsets.zero,
            onTap: () => setState(() => currentMode = e),
            trailing: isSelected
                ? Icon(Icons.check, color: context.primary)
                : null,
          );
        }),
        const SizedBox(height: AppDimens.x4s),
        PrimaryButton(
          onPressed: () {
            context.read<ThemeCubit>().saveThemeMode(currentMode);
            Navigator.pop(context);
          },
          text: context.l10n.english,
        ),
      ],
    );
  }

  Widget _buildIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return const Icon(Icons.settings_brightness);
      case ThemeMode.light:
        return const Icon(Icons.wb_sunny);
      case ThemeMode.dark:
        return const Icon(Icons.nights_stay);
    }
  }

  String _getTitle(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return context.l10n.english;
      case ThemeMode.light:
        return context.l10n.english;
      case ThemeMode.dark:
        return context.l10n.english;
    }
  }
}
