import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../profile_data.dart';
import 'profile_sheet.dart';

/// `modal-settings`: the reference's three switches plus the language selector.
/// Dark mode changes colours only; every geometry value stays identical.
Future<void> showAppSettingsSheet({
  required BuildContext context,
  required bool darkMode,
  required String language,
  required ValueChanged<bool> onDarkModeChanged,
  required ValueChanged<String> onLanguageChanged,
}) {
  return showProfileSheet<void>(
    context: context,
    maxHeightFactor: 0.85,
    builder: (_) => ProfileSettingsSheet(
      darkMode: darkMode,
      language: language,
      onDarkModeChanged: onDarkModeChanged,
      onLanguageChanged: onLanguageChanged,
    ),
  );
}

class ProfileSettingsSheet extends StatefulWidget {
  const ProfileSettingsSheet({
    super.key,
    required this.darkMode,
    required this.language,
    required this.onDarkModeChanged,
    required this.onLanguageChanged,
  });

  final bool darkMode;
  final String language;
  final ValueChanged<bool> onDarkModeChanged;
  final ValueChanged<String> onLanguageChanged;

  @override
  State<ProfileSettingsSheet> createState() => _ProfileSettingsSheetState();
}

class _ProfileSettingsSheetState extends State<ProfileSettingsSheet> {
  late bool _push = true;
  late bool _sms = true;
  late bool _dark = widget.darkMode;
  late String _language = widget.language;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ProfileSheet(
      title: 'App Settings',
      icon: Icons.settings,
      maxHeightFactor: 0.85,
      footer: ProfileFooterButton(
        label: 'Save Preferences',
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ToggleRow(
            title: 'Push Notifications',
            subtitle: 'Attendance, homework & exam alerts',
            value: _push,
            palette: palette,
            onChanged: (value) {
              setState(() => _push = value);
              FloatingToast.show(
                context,
                value
                    ? 'Push notifications enabled'
                    : 'Push notifications disabled',
                bottom: true,
              );
            },
          ),
          const SizedBox(height: 10),
          _ToggleRow(
            title: 'SMS Alerts to Parents',
            subtitle: 'Immediate absent & bus status SMS',
            value: _sms,
            palette: palette,
            onChanged: (value) {
              setState(() => _sms = value);
              FloatingToast.show(
                context,
                value ? 'Parent SMS alerts active' : 'Parent SMS alerts paused',
                bottom: true,
              );
            },
          ),
          const SizedBox(height: 10),
          _ToggleRow(
            title: 'Dark Mode Theme',
            subtitle: 'Soft high-contrast nighttime view',
            value: _dark,
            palette: palette,
            onChanged: (value) {
              setState(() => _dark = value);
              widget.onDarkModeChanged(value);
              FloatingToast.show(
                context,
                value ? 'Dark Mode preview enabled' : 'Light mode restored',
                bottom: true,
              );
            },
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: palette.profileLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Language / भाषा',
                        style: AppTypography.profileLabelMd.copyWith(
                          color: palette.profileInk,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Select system display dialect',
                        style: AppTypography.profileBodySm.copyWith(
                          color: palette.profileFaint,
                        ),
                      ),
                    ],
                  ),
                ),
                DropdownButton<String>(
                  value: _language,
                  underline: const SizedBox.shrink(),
                  borderRadius: BorderRadius.circular(8),
                  dropdownColor: palette.profileCard,
                  style: AppTypography.profileLabelMd.copyWith(
                    color: palette.profileInk,
                  ),
                  items: [
                    for (final option in ProfileData.languages)
                      DropdownMenuItem<String>(
                        value: option.$1,
                        child: Text(option.$2),
                      ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => _language = value);
                    widget.onLanguageChanged(value);
                    FloatingToast.show(
                      context,
                      value == 'ne'
                          ? 'भाषा नेपालीमा परिवर्तन भयो'
                          : 'Language changed to English',
                      bottom: true,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.palette,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final AppPalette palette;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.profileLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.profileLabelMd.copyWith(
                    color: palette.profileInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTypography.profileBodySm.copyWith(
                    color: palette.profileFaint,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: palette.onPrimary,
            activeTrackColor: palette.profileContainerInk,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: palette.profileDivider,
          ),
        ],
      ),
    );
  }
}
