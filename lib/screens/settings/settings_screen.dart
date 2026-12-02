import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/auth/biometric_gate.dart';
import '../../core/design_system.dart';
import '../../core/navigation/app_navigation.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import '../shell/app_bottom_nav.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onAccountTap,
    required this.onMoreTap,
    this.showBottomNav = true,
    this.showHeader = true,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onAccountTap;
  final VoidCallback onMoreTap;
  final bool showBottomNav;
  final bool showHeader;

  @override
  State<SettingsScreen> createState() => SettingsScreenState();
}

class SettingsScreenState extends State<SettingsScreen> {
  static const _kPush = 'guras_setting_push_notifications';
  static const _kExam = 'guras_setting_exam_alerts';
  static const _kNotices = 'guras_setting_school_notices';
  static const _kCache = 'guras_cache_size_mb';

  bool _push = true;
  bool _exam = true;
  bool _notices = true;
  bool _biometric = false;
  double _cacheMb = 12.4;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _push = prefs.getBool(_kPush) ?? true;
      _exam = prefs.getBool(_kExam) ?? true;
      _notices = prefs.getBool(_kNotices) ?? true;
      _biometric = prefs.getBool(kBiometricEnabledKey) ?? false;
      _cacheMb = prefs.getDouble(_kCache) ?? 12.4;
      _loading = false;
    });
  }

  Future<void> _setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<void> _setCache(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_kCache, value);
  }

  void _toast(String message) {
    FloatingToast.show(context, message);
  }

  Future<void> openThemeDrawer() => _openThemeDrawer();

  Future<void> _openThemeDrawer() async {
    final controller = AppThemeScope.controllerOf(context);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _ThemePaletteSheet(controller: controller),
    );
  }

  Future<void> _openChangePassword() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _ChangePasswordSheet(),
    );
  }

  Future<void> _toggleBiometric(bool next) async {
    HapticFeedback.selectionClick();
    if (!next) {
      setState(() => _biometric = false);
      await _setBool(kBiometricEnabledKey, false);
      _toast('Biometric Login disabled');
      return;
    }

    final auth = LocalAuthentication();
    try {
      final supported = await auth.isDeviceSupported();
      final canCheck = await auth.canCheckBiometrics;
      if (!supported || !canCheck) {
        _toast('Biometric authentication is not available on this device');
        return;
      }

      final authenticated = await auth.authenticate(
        localizedReason: 'Use your fingerprint or face to enable Biometric Login',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
      if (!mounted) return;

      setState(() => _biometric = authenticated);
      await _setBool(kBiometricEnabledKey, authenticated);
      if (authenticated) HapticFeedback.mediumImpact();
      _toast(
        authenticated
            ? 'Biometric Login enabled'
            : 'Biometric Login disabled',
      );
    } on LocalAuthException catch (error) {
      if (!mounted) return;
      _toast(
        error.code == LocalAuthExceptionCode.userCanceled
            ? 'Biometric authentication cancelled'
            : 'Biometric authentication is not available on this device',
      );
    } on PlatformException {
      if (!mounted) return;
      _toast('Biometric authentication is not available on this device');
    }
  }

  Future<void> _clearCache() async {
    if (_cacheMb <= 0) {
      _toast('Cache is already clean!');
      return;
    }
    final old = _cacheMb;
    setState(() => _cacheMb = -1);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _cacheMb = 0);
    await _setCache(0);
    _toast('Cache cleared successfully! (${old.toStringAsFixed(1)} MB freed)');
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final controller = AppThemeScope.controllerOf(context);
    final settings = controller.settings;
    final isDark = settings.mode == AppBrightnessMode.dark;
    final preset = themePresetByKey(settings.presetKey);

    return Scaffold(
      backgroundColor: palette.background,
      body: Column(
        children: [
          if (widget.showHeader)
            _SettingsHeader(
              onBack: widget.onBack ?? () => AppNavigation.handleBack(context),
              onPaletteTap: _openThemeDrawer,
            ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
                    children: [
                      _SettingsCard(
                        title: 'APPEARANCE & THEME',
                        children: [
                          _SettingsRow(
                            icon: Icons.palette_outlined,
                            iconBg: palette.secondary,
                            iconColor: palette.primary,
                            title: 'Color Theme',
                            subtitle: preset?.label ?? 'Theme',
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 20, height: 20,
                                  decoration: BoxDecoration(
                                    color: palette.primary,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: palette.surface, width: 1.5),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(Icons.chevron_right, color: palette.textMuted, size: 20),
                              ],
                            ),
                            onTap: _openThemeDrawer,
                          ),
                          _CardDivider(),
                          _SettingsRow(
                            icon: isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                            iconBg: const Color(0xFFFFF1F2),
                            iconColor: const Color(0xFFBE123C),
                            title: 'Dark Mode',
                            subtitle: isDark ? 'Reduced eye strain' : 'Reduce eye strain',
                            trailing: _SettingsSwitch(
                              value: isDark,
                              onChanged: (v) {
                                HapticFeedback.selectionClick();
                                controller.setMode(v ? AppBrightnessMode.dark : AppBrightnessMode.light);
                                _toast(v ? 'Dark Mode enabled' : 'Light Mode enabled');
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _SettingsCard(
                        title: 'NOTIFICATIONS',
                        children: [
                          _SettingsRow(
                            icon: Icons.notifications_active_outlined,
                            iconBg: const Color(0xFFFFF1F2),
                            iconColor: const Color(0xFFBE123C),
                            title: 'Push Notifications',
                            trailing: _SettingsSwitch(
                              value: _push,
                              onChanged: (v) async { setState(() => _push = v); await _setBool(_kPush, v); _toast(v ? 'Notification preference enabled' : 'Notification preference disabled'); },
                            ),
                          ),
                          _CardDivider(),
                          _SettingsRow(
                            icon: Icons.event_note_outlined,
                            iconBg: const Color(0xFFFFFBEB),
                            iconColor: const Color(0xFFB45309),
                            title: 'Exam & Homework Alerts',
                            trailing: _SettingsSwitch(
                              value: _exam,
                              onChanged: (v) async { setState(() => _exam = v); await _setBool(_kExam, v); _toast(v ? 'Notification preference enabled' : 'Notification preference disabled'); },
                            ),
                          ),
                          _CardDivider(),
                          _SettingsRow(
                            icon: Icons.campaign_outlined,
                            iconBg: const Color(0xFFEFF6FF),
                            iconColor: const Color(0xFF1D4ED8),
                            title: 'School Notices',
                            trailing: _SettingsSwitch(
                              value: _notices,
                              onChanged: (v) async { setState(() => _notices = v); await _setBool(_kNotices, v); _toast(v ? 'Notification preference enabled' : 'Notification preference disabled'); },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _SettingsCard(
                        title: 'SECURITY & ACCOUNT',
                        children: [
                          _SettingsRow(
                            icon: Icons.key_outlined,
                            iconBg: const Color(0xFFFFF1F2),
                            iconColor: const Color(0xFFBE123C),
                            title: 'Change Password',
                            subtitle: 'Update your access password',
                            trailing: Icon(Icons.chevron_right, color: palette.textMuted, size: 20),
                            onTap: _openChangePassword,
                          ),
                          _CardDivider(),
                          _SettingsRow(
                            icon: Icons.fingerprint,
                            iconBg: const Color(0xFFFFF1F2),
                            iconColor: const Color(0xFFBE123C),
                            title: 'Biometric Login',
                            subtitle: _biometric ? 'Active (Face ID / Fingerprint)' : 'Face ID / Fingerprint unlock',
                            trailing: _SettingsSwitch(value: _biometric, onChanged: _toggleBiometric),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _SettingsCard(
                        title: 'SUPPORT & ABOUT',
                        children: [
                          _SettingsRow(
                            icon: Icons.help_outline,
                            iconBg: const Color(0xFFF0F9FF),
                            iconColor: const Color(0xFF0369A1),
                            title: 'Help & Feedback',
                            trailing: Icon(Icons.chevron_right, color: palette.textMuted, size: 20),
                            onTap: () => _toast('Opening Support & Help center...'),
                          ),
                          _CardDivider(),
                          _SettingsRow(
                            icon: Icons.cleaning_services_outlined,
                            iconBg: const Color(0xFFECFDF5),
                            iconColor: const Color(0xFF047857),
                            title: 'Clear Cache',
                            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                              Text(_cacheMb < 0 ? 'Clearing...' : '${_cacheMb.toStringAsFixed(1)} MB', style: AppTypography.bodySmall.copyWith(color: palette.textMuted, fontWeight: FontWeight.w600)),
                              const SizedBox(width: 4),
                              Icon(Icons.chevron_right, color: palette.textMuted, size: 20),
                            ]),
                            onTap: _clearCache,
                          ),
                          _CardDivider(),
                          _SettingsRow(
                            icon: Icons.info_outline,
                            iconBg: palette.isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
                            iconColor: palette.textMuted,
                            title: 'App Version',
                            trailing: Text('v2.4.0', style: AppTypography.bodySmall.copyWith(color: palette.textMuted)),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ],
      ),
      bottomNavigationBar: widget.showBottomNav
          ? AppBottomNav(
              currentIndex: 4,
              onTap: (i) {
                if (i == 0) widget.onHomeTap();
                if (i == 1) widget.onAccountTap();
                if (i == 2) AppNavigation.current?.openTab(2);
                if (i == 3) AppNavigation.current?.openTab(3);
                if (i == 4) AppNavigation.current?.openTab(4);
              },
            )
          : null,
    );
  }
}

class _SettingsHeader extends StatelessWidget {
  const _SettingsHeader({required this.onBack, required this.onPaletteTap});
  final VoidCallback onBack;
  final VoidCallback onPaletteTap;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final top = MediaQuery.viewPaddingOf(context).top;
    return Container(
      padding: EdgeInsets.only(top: top),
      decoration: BoxDecoration(color: palette.primary, boxShadow: AppShadows.header),
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Stack(alignment: Alignment.center, children: [
            Align(alignment: Alignment.centerLeft, child: IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back), color: palette.onPrimary, tooltip: 'Back')),
            Text('Settings', style: AppTypography.titleMedium.copyWith(color: palette.onPrimary, fontWeight: FontWeight.w700, fontSize: 20)),
            Align(alignment: Alignment.centerRight, child: IconButton(onPressed: onPaletteTap, icon: const Icon(Icons.palette_outlined), color: palette.onPrimary, tooltip: 'Theme Palette')),
          ]),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.title, required this.children});
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      decoration: BoxDecoration(
        color: palette.surface, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(title, style: AppTypography.labelSmall.copyWith(color: palette.textMuted, fontWeight: FontWeight.w700, letterSpacing: 0.8, fontSize: 11)),
        ),
        ...children,
      ]),
    );
  }
}

class _CardDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Divider(height: 1, thickness: 1, color: palette.border.withValues(alpha: 0.7));
  }
}

class _SettingsSwitch extends StatelessWidget {
  const _SettingsSwitch({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Switch.adaptive(
      value: value,
      activeThumbColor: palette.onPrimary,
      activeTrackColor: palette.primary,
      onChanged: onChanged,
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.icon, required this.iconBg, required this.iconColor, required this.title, this.subtitle, required this.trailing, this.onTap});
  final IconData icon; final Color iconBg; final Color iconColor; final String title; final String? subtitle; final Widget trailing; final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      child: Row(children: [
        Container(width: 28, height: 28, decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle), child: Icon(icon, size: 16, color: iconColor)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppTypography.bodyMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w600, fontSize: 14)),
          if (subtitle != null) ...[const SizedBox(height: 1), Text(subtitle!, style: AppTypography.bodySmall.copyWith(color: palette.textMuted, fontSize: 12))],
        ])),
        const SizedBox(width: 8),
        trailing,
      ]),
    );
    if (onTap == null) return row;
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(10), child: row);
  }
}

class _ThemePaletteSheet extends StatelessWidget {
  const _ThemePaletteSheet({required this.controller});
  final ThemeController controller;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final settings = controller.settings;
    return Container(
      decoration: BoxDecoration(color: palette.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
      padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + MediaQuery.paddingOf(context).bottom),
      child: SafeArea(top: false, child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 48, height: 5, decoration: BoxDecoration(color: palette.border, borderRadius: BorderRadius.circular(99))),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Theme Palette', style: AppTypography.titleMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700)),
            Text('Choose accent colors for Guras EMS', style: AppTypography.bodySmall.copyWith(color: palette.textMuted)),
          ])),
          IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.close, color: palette.textMuted)),
        ]),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: kThemePresets.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.0),
          itemBuilder: (context, i) {
            final p = kThemePresets[i];
            final selected = p.key == settings.presetKey;
            return InkWell(
              onTap: () { controller.setPreset(p.key); FloatingToast.show(context, 'Applied ${p.label}'); Navigator.pop(context); },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                decoration: BoxDecoration(color: selected ? palette.secondary : palette.background, borderRadius: BorderRadius.circular(16), border: Border.all(color: selected ? palette.primary : palette.border, width: selected ? 1.5 : 1)),
                padding: const EdgeInsets.all(8),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(width: 28, height: 28, decoration: BoxDecoration(color: p.primary, shape: BoxShape.circle), child: selected ? const Icon(Icons.check, color: Colors.white, size: 16) : null),
                  const SizedBox(height: 8),
                  Text(p.label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTypography.bodySmall.copyWith(color: palette.textStrong, fontSize: 11, fontWeight: FontWeight.w600)),
                ]),
              ),
            );
          },
        ),
      ])),
    );
  }
}

class _ChangePasswordSheet extends StatefulWidget {
  const _ChangePasswordSheet();
  @override
  State<_ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends State<_ChangePasswordSheet> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _showCurrent = false, _showNext = false, _showConfirm = false;
  String? _errCurrent, _errNext, _errConfirm;
  @override
  void dispose() { _current.dispose(); _next.dispose(); _confirm.dispose(); super.dispose(); }
  double get _strength {
    final v = _next.text; if (v.isEmpty) return 0; var score = 0;
    if (v.length >= 6) score++; if (v.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(v) && RegExp(r'[a-z]').hasMatch(v)) score++;
    if (RegExp(r'\d').hasMatch(v) || RegExp(r'[^A-Za-z0-9]').hasMatch(v)) score++;
    return (score / 4).clamp(0, 1).toDouble();
  }
  String get _strengthLabel { final s = _strength; if (_next.text.isEmpty) return 'Too short'; if (s <= 0.25) return 'Weak'; if (s <= 0.75) return 'Medium'; return 'Strong'; }
  Color _strengthColor() { final s = _strength; if (_next.text.isEmpty) return Colors.grey; if (s <= 0.25) return const Color(0xFFF43F5E); if (s <= 0.75) return const Color(0xFFF59E0B); return const Color(0xFF10B981); }
  void _submit() {
    setState(() {
      _errCurrent = _current.text.trim().isEmpty ? 'Please enter your current password.' : null;
      _errNext = _next.text.trim().length < 6 ? 'New password must be at least 6 characters.' : null;
      _errConfirm = (_confirm.text != _next.text || _confirm.text.isEmpty) ? 'Passwords do not match.' : null;
    });
    if (_errCurrent != null || _errNext != null || _errConfirm != null) return;
    Navigator.pop(context);
    FloatingToast.show(context, 'Password changed successfully!');
  }
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        decoration: BoxDecoration(color: palette.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
        padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + MediaQuery.paddingOf(context).bottom),
        child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Center(child: Container(width: 48, height: 5, decoration: BoxDecoration(color: palette.border, borderRadius: BorderRadius.circular(99)))),
          const SizedBox(height: 16),
          Row(children: [
            Container(width: 28, height: 28, decoration: const BoxDecoration(color: Color(0xFFFFF1F2), shape: BoxShape.circle), child: const Icon(Icons.lock_reset, size: 16, color: Color(0xFFBE123C))),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Change Password', style: AppTypography.titleMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700)),
              Text('Secure your Guras EMS account', style: AppTypography.bodySmall.copyWith(color: palette.textMuted)),
            ])),
            IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.close, color: palette.textMuted)),
          ]),
          const SizedBox(height: 12),
          _PwdField(label: 'Current Password', controller: _current, obscure: !_showCurrent, onToggle: () => setState(() => _showCurrent = !_showCurrent), error: _errCurrent),
          const SizedBox(height: 12),
          _PwdField(label: 'New Password', controller: _next, obscure: !_showNext, onToggle: () => setState(() => _showNext = !_showNext), error: _errNext, onChanged: (_) => setState(() {})),
          const SizedBox(height: 6),
          ClipRRect(borderRadius: BorderRadius.circular(99), child: LinearProgressIndicator(value: _strength == 0 ? 0 : _strength, minHeight: 6, backgroundColor: palette.border, color: _strengthColor())),
          const SizedBox(height: 4),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Strength:', style: AppTypography.bodySmall.copyWith(color: palette.textMuted, fontSize: 11)),
            Text(_strengthLabel, style: AppTypography.bodySmall.copyWith(color: _strengthColor(), fontWeight: FontWeight.w600, fontSize: 11)),
          ]),
          const SizedBox(height: 12),
          _PwdField(label: 'Confirm New Password', controller: _confirm, obscure: !_showConfirm, onToggle: () => setState(() => _showConfirm = !_showConfirm), error: _errConfirm),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), style: OutlinedButton.styleFrom(foregroundColor: palette.textMuted, side: BorderSide(color: palette.border), padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Cancel'))),
            const SizedBox(width: 10),
            Expanded(child: FilledButton(onPressed: _submit, style: FilledButton.styleFrom(backgroundColor: palette.primary, foregroundColor: palette.onPrimary, padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Update Password'))),
          ]),
        ])),
      ),
    );
  }
}

class _PwdField extends StatelessWidget {
  const _PwdField({required this.label, required this.controller, required this.obscure, required this.onToggle, this.error, this.onChanged});
  final String label; final TextEditingController controller; final bool obscure; final VoidCallback onToggle; final String? error; final ValueChanged<String>? onChanged;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: AppTypography.bodySmall.copyWith(color: palette.textStrong, fontWeight: FontWeight.w600)),
      const SizedBox(height: 6),
      TextField(
        controller: controller, obscureText: obscure, onChanged: onChanged,
        decoration: InputDecoration(
          filled: true, fillColor: palette.background, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: palette.border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: palette.border)),
          suffixIcon: IconButton(onPressed: onToggle, icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: palette.textMuted)),
        ),
      ),
      if (error != null) ...[const SizedBox(height: 4), Text(error!, style: const TextStyle(color: Color(0xFFF43F5E), fontSize: 11))],
    ]);
  }
}

