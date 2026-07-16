part of 'setting_screen.dart';

class _SettingContent extends StatefulWidget {
  const _SettingContent();

  @override
  State<_SettingContent> createState() => _SettingContentState();
}

class _SettingContentState extends State<_SettingContent> {
  bool isDarkModeEnabled = false;
  bool isBiometricEnabled = false;
  bool isNotificationsEnabled = false;
  bool isAllowToggle = false;
 // bool isOwner = true;
  late ValueNotifier<bool> controllerThem;
  late ValueNotifier<bool> controllerNotification;
  late ValueNotifier<bool> controllerBiometric;
  late ValueNotifier<bool> controllerToggle;
  bool _isRevertingToggleProgrammatically = false;

  @override
  void initState() {
    super.initState();

    /// Theme
    isDarkModeEnabled =
        context.read<ThemeCubit>().currentMode == ThemeMode.dark;
    controllerThem = ValueNotifier<bool>(isDarkModeEnabled);
    controllerThem.addListener(() {
      context.read<ThemeCubit>().saveThemeMode(
        controllerThem.value ? ThemeMode.dark : ThemeMode.light,
      );
      setState(() {
        if (controllerThem.value) {
          isDarkModeEnabled = true;
        } else {
          isDarkModeEnabled = false;
        }
      });
    });

    /// Notification
    isNotificationsEnabled = context
        .read<SettingCubit>()
        .isNotificationsEnabled;
    controllerNotification = ValueNotifier<bool>(isNotificationsEnabled);
    controllerNotification.addListener(() {
      context.read<SettingCubit>().saveIsNotificationsEnabled(
        controllerNotification.value,
      );
      setState(() {
        if (controllerNotification.value) {
          isNotificationsEnabled = true;
        } else {
          isNotificationsEnabled = false;
        }
      });
    });

    /// Biometric

    isBiometricEnabled = context.read<BiometricCubit>().isEnabledBiometrics;
    controllerBiometric = ValueNotifier<bool>(isBiometricEnabled);
    controllerBiometric.addListener(() {
      context.read<BiometricCubit>().changeEnabledBiometrics(
        controllerBiometric.value,
      );
      setState(() {
        if (controllerBiometric.value) {
          isBiometricEnabled = true;
        } else {
          isBiometricEnabled = false;
        }
      });
    });

    //toggle user
   // final cubit = context.read<LoginCubit>();
    final user=context.read<AttendanceCubit>().userModel;
    final cubitSetting = context.read<SettingCubit>();
    cubitSetting.allowToggleEnabled().then((_) {
      setState(() {
        isAllowToggle = cubitSetting.allowToggle;
      });
    });
   // ..allowToggleEnabled()
    cubitSetting.loadCurrentRole();
  //  isAllowToggle = cubitSetting.allowToggle;
    controllerToggle = ValueNotifier<bool>(
      cubitSetting.currentRole == UserRole.owner,
    );
    controllerToggle.addListener(() {
      if (_isRevertingToggleProgrammatically) return;

      final role = controllerToggle.value
          ? UserRole.owner
          : UserRole.employee;
      final form = role == UserRole.employee
          ? ChangeUserFormModel(
        user_id: user.employee_id,
        company_id: user.companyId,
        user_type: 'employee',
      )
          : ChangeUserFormModel(
        user_id: user.user_id,
        company_id: user.companyId,
        user_type: 'owner',
      );

      cubitSetting.switchRole(role, form);
    });

  }

  @override
  Widget build(BuildContext context) {
    final user=context.read<AttendanceCubit>().userModel;
    return BlocListener<SettingCubit, SettingState>(
      listener: (context, state) {
        state.whenOrNull(
          switchRoleError: (message) {
            final cubit = context.read<SettingCubit>();
            _isRevertingToggleProgrammatically = true;
            controllerToggle.value = cubit.currentRole == UserRole.owner;
            _isRevertingToggleProgrammatically = false;
          },
        );
      },
      child: Scaffold(
      body: MainScrollBody(
        onRefresh: () async {},
        header: const CustomAppBar(),
        mainView: Container(
          margin: const EdgeInsetsGeometry.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle(context.l10n.settingProfile),
                const SizedBox(height: 16),
                _buildSettingsCard([
                  _buildSettingsItem(
                    iconPath: Assets.svg.icUser.path,
                    title: context.l10n.personalInfo,
                    subtitle: context.l10n.personalTitle,
                    onTap: () {

                      user.role=='employee' ?
                      context.router.pushPath(RoutePaths.profile):
                      context.router.pushPath(RoutePaths.ownerProfile);
                    },
                  ),

                  if (user.role=='employee')
          const SizedBox() else
            _buildSettingsItem(
                    iconPath: Assets.svg.company.path,
                    title: context.l10n.companies,
                    subtitle:context.l10n.changeCompany,
                    onTap: () {
                      context.router.pushPath(RoutePaths.ownerCompanies);
                    },
                  )  ,
                  _buildSettingsItem(
                    iconPath: Assets.svg.icScurity.path,
                    title: context.l10n.password,
                    subtitle: context.l10n.securityTitle,
                    onTap: () {
                      context.router.pushPath(RoutePaths.changePasswordScreen);
                    },
                  ),
                  BlocBuilder<SettingCubit, SettingState>(
                    buildWhen: (_, _) => true,
                    builder: (context, state) {
                      final cubit = context.read<SettingCubit>();

                      if (!cubit.allowToggle) {
                        return const SizedBox();
                      }
                      return _buildToggleItem(
                        iconPath: Assets.svg.people.path,
                        title: 'وضع الموظف/المدير',
                        subtitle: 'الإنتقال بين نوع المستخدم بالتطبيق',
                        value: controllerToggle.value,
                        controller: controllerToggle,
                        onChanged: (value) {
                          controllerToggle.value = value;
                        },
                      );
                    },
                  ),

                  //   if (isAllowToggle ==true) _buildToggleItem(
                //     iconPath: Assets.svg.people.path,
                //     title: 'وضع الموظف/المدير',
                //     subtitle: 'الإنتقال بين نوع المستخدم بالتطبيق',
                //      value: controllerToggle.value,
                //     controller: controllerToggle,
                //       onChanged: (value) {
                //         controllerToggle.value = value;
                //       },
                //   ) else const SizedBox(),
                 ]),
                const SizedBox(height: 16),
                // // Preferences Section
                _buildSectionTitle(context.l10n.favourite),
                const SizedBox(height: 16),

                _buildSettingsCard([
                  _buildSettingsItem(
                    iconPath: Assets.svg.icWorled.path,
                    title: context.l10n.appLanguage,
                    subtitle: context.l10n.languageTitle,
                    onTap: () {
                      _showLanguageSelection(context);
                    },
                  ),
                  _buildToggleItem(
                    iconPath: Assets.svg.icMoon.path,
                    title: context.l10n.darkMode,
                    subtitle: context.l10n.darkTitle,
                    controller: controllerThem,
                    value: isDarkModeEnabled,
                    onChanged: (value) {},
                  ),
                  if (user.role=='employee') _buildToggleItem(
                    iconPath: Assets.svg.svgBiometric2.path,
                    title: context.l10n.biometricAuthentication,
                    subtitle: 'Enable or Disable biometric',
                    value: isBiometricEnabled,
                    controller: controllerBiometric,
                    onChanged: (value) {},
                  ) else const SizedBox(),
                  _buildToggleItem(
                    iconPath: Assets.svg.icBell.path,
                    title: context.l10n.notification,
                    subtitle: context.l10n.notificationTitle,
                    value: isNotificationsEnabled,
                    controller: controllerNotification,
                    onChanged: (value) {},
                  ),
                ]),

                const SizedBox(height: 24),

                // Help & Support Section
                _buildSectionTitle(context.l10n.support),
                const SizedBox(height: 16),

                _buildSettingsCard([
                  _buildSettingsItem(
                    iconPath: Assets.svg.icQuestion.path,
                    title: context.l10n.faq,
                    subtitle: context.l10n.commonTitle,
                    onTap: () {
                      context.router.pushPath(RoutePaths.faqData);
                    },
                  ),
                  _buildSettingsItem(
                    iconPath: Assets.svg.icSend.path,
                    title: context.l10n.contact,
                    subtitle: context.l10n.contactTitle,
                    onTap: () {
                      context.router.pushPath(RoutePaths.contactUs);
                    },
                  ),
                ]),
                // Logout Section
                _buildLogoutCard(context),
                const SizedBox(width: 50),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }

  void _showLanguageSelection(BuildContext context) {
    context.openBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: const ModalSheetWrapper(
        title: '',
        hasCloseButton: false,
        child: LanguageWidget(isFromSetting: true),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return MainCardWidget(
      child: Column(children: children),
    );
  }

  Widget _buildSettingsItem({
    required String iconPath,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: ShapeDecoration(
                color: context.primary.withValues(alpha: 0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7.43),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: DirectionalSvg(
                  assetName: iconPath,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.labelMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.02,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: context.labelMedium?.copyWith(
                      color: context.labelMedium?.color?.withValues(
                        alpha: .5,
                      ),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.02,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            DirectionalSvg(
              assetName: Assets.svg.icArrowGo.path,

              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required String iconPath,
    required String title,
    required String subtitle,
    required bool value,
    required ValueNotifier<bool> controller,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: ShapeDecoration(
              color: context.primary.withValues(alpha: 0.08),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7.43),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(
                iconPath,
                fit: BoxFit.fill,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.labelMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.02,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: context.labelMedium?.copyWith(
                    color: context.labelMedium?.color?.withValues(
                      alpha: .5,
                    ),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.02,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Toggle Switch
          Transform.scale(
            scale: 0.8,
            child: AdvancedSwitch(
              controller: controller,
              initialValue: value,
              onChanged: (value) => onChanged,

              inactiveColor: Colors.grey,
              activeColor: const Color(0xFFFFBB00),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutCard(BuildContext context) {
    return InkWell(
      onTap: () async {
        // Handle logout
        await context.read<SettingCubit>().logout();
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,

        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Text(
            context.l10n.logOut,
            style: context.labelLarge?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFF4D4D),
            ),
          ),
        ),
      ),
    );
  }
}
