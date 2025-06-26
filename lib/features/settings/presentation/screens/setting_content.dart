part of 'setting_screen.dart';

class _SettingContent extends StatelessWidget {
  const _SettingContent();

  @override
  Widget build(BuildContext context) {
    final settingCubit = context.read<SettingCubit>();

    return Column(
      children: [
        const SizedBox(height: AppDimens.x2s),
        SettingRowWidget(
          onTap: () => _showLanguageSelection(context),
          title: context.l10n.english,
          leadingPath: Assets.svg.icLanguage.path,
        ),
        SettingRowWidget(
          onTap: () => _showThemeSelectionSheet(context),
          title: context.l10n.english,
          leadingPath: Assets.svg.icTheme.path,
        ),
        SettingRowWidget(
          onTap: () => _showUnregisterDialog(context, settingCubit),
          title: context.l10n.english,
          leadingPath: Assets.svg.icLogout.path,
        ),
        SettingRowWidget(
          onTap: () => _showLogoutDialog(context, settingCubit),
          title: context.l10n.english,
          leadingPath: Assets.svg.icLogout.path,
        ),
      ],
    );
  }

  void _showLanguageSelection(BuildContext context) {
    context.showBottomSheet(
      ModalSheetWrapper(
        title: context.l10n.english,
        child: const LanguageWidget(isFromSetting: true),
      ),
    );
  }

  void _showUnregisterDialog(BuildContext context, SettingCubit settingCubit) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => GestureDetector(
        onTap: () => Navigator.pop(dialogContext),
        child: CustomAlertDialog(
          title: context.l10n.english,
          leading: _buildDialogIcon(),
          onConfirm: () {
            Navigator.pop(dialogContext, true);
          },
          onCancel: () => Navigator.pop(dialogContext),
          confirmText: context.l10n.english.toUpperCase(),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, SettingCubit settingCubit) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => GestureDetector(
        onTap: () => Navigator.pop(dialogContext),
        child: CustomAlertDialog(
          title: context.l10n.english,
          leading: _buildDialogIcon(),
          onConfirm: () {
            Navigator.pop(dialogContext, true);
            settingCubit.logout();
          },
          onCancel: () => Navigator.pop(dialogContext),
          confirmText: context.l10n.english.toUpperCase(),
        ),
      ),
    );
  }

  Widget _buildDialogIcon() {
    return Container(
      margin: const EdgeInsets.all(AppDimens.x5s),
      child: Assets.svg.icInfo.svg(
        height: 50,
        width: 50,
        colorFilter: const ColorFilter.mode(
          ThemeColors.primary,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  void _showThemeSelectionSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return ModalSheetWrapper(
          title: context.l10n.english,
          child: const ThemeSelectionView(),
        );
      },
    );
  }
}
