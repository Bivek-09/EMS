import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import 'profile_sheet.dart';

/// `modal-password`: three password inputs with reveal toggles and the same
/// length-based strength meter as the reference.
Future<void> showChangePasswordSheet({required BuildContext context}) {
  return showProfileSheet<void>(
    context: context,
    maxHeightFactor: 0.9,
    builder: (_) => const ProfilePasswordSheet(),
  );
}

class ProfilePasswordSheet extends StatefulWidget {
  const ProfilePasswordSheet({super.key});

  @override
  State<ProfilePasswordSheet> createState() => _ProfilePasswordSheetState();
}

class _ProfilePasswordSheetState extends State<ProfilePasswordSheet> {
  final TextEditingController _current = TextEditingController();
  final TextEditingController _next = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  final List<bool> _visible = [false, false, false];

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  double get _strength =>
      _next.text.length < 6 ? 0.25 : (_next.text.length < 10 ? 0.6 : 1.0);

  (String, Color, bool) get _strengthLabel {
    final palette = AppColors.of(context);
    if (_next.text.isEmpty) {
      return ('Weak', palette.profileErrorInk, false);
    }
    if (_next.text.length < 6) {
      return ('Too Short', palette.profileErrorInk, false);
    }
    if (_next.text.length < 10) {
      return ('Medium', StitchColors.profileAmber600, false);
    }
    return ('Strong Key', StitchColors.emerald700, true);
  }

  void _submit() {
    if (_next.text != _confirm.text) {
      FloatingToast.show(context, 'Passwords do not match!', bottom: true);
      return;
    }
    if (_next.text.isEmpty) return;
    Navigator.of(context).pop();
    FloatingToast.show(context, 'Password updated successfully!', bottom: true);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final strength = _strengthLabel;

    return ProfileSheet(
      title: 'Change Password',
      maxHeightFactor: 0.9,
      footer: ProfileFooterButton(label: 'Update Security Key', onTap: _submit),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PasswordField(
            label: 'Current Password',
            hint: '••••••••',
            controller: _current,
            obscured: !_visible[0],
            palette: palette,
            onToggle: () => setState(() => _visible[0] = !_visible[0]),
          ),
          const SizedBox(height: 14),
          _PasswordField(
            label: 'New Password',
            hint: 'Minimum 8 characters',
            controller: _next,
            obscured: !_visible[1],
            palette: palette,
            onToggle: () => setState(() => _visible[1] = !_visible[1]),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: _strength,
                    minHeight: 6,
                    backgroundColor: palette.profileDivider,
                    color: strength.$2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                strength.$1,
                style: AppTypography.profileBodySm.copyWith(
                  color: strength.$2,
                  fontWeight: strength.$3 ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _PasswordField(
            label: 'Confirm New Password',
            hint: 'Re-enter new password',
            controller: _confirm,
            obscured: !_visible[2],
            palette: palette,
            onToggle: () => setState(() => _visible[2] = !_visible[2]),
          ),
        ],
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.obscured,
    required this.palette,
    required this.onToggle,
    this.onChanged,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscured;
  final AppPalette palette;
  final VoidCallback onToggle;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.profileLabelMd.copyWith(
            color: palette.profileInk,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          obscureText: obscured,
          onChanged: onChanged,
          style: AppTypography.profileBodyMd.copyWith(
            color: palette.profileInk,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.profileBodyMd.copyWith(
              color: palette.profileFaint,
            ),
            filled: true,
            fillColor: palette.profileLow,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            suffixIcon: IconButton(
              onPressed: onToggle,
              icon: Icon(
                obscured ? Icons.visibility : Icons.visibility_off,
                size: 18,
                color: palette.profileFaint,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: palette.profileContainerInk),
            ),
          ),
        ),
      ],
    );
  }
}
