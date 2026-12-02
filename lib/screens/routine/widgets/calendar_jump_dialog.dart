import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../routine_data.dart';

/// The "Jump to Date" dialog opened by the calendar icon in the header.
Future<void> showCalendarJumpDialog({
  required BuildContext context,
  required String activeDay,
  required ValueChanged<String> onDaySelected,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close jump to date',
    barrierColor: StitchColors.blackAt40,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, _, _) =>
        _JumpDialog(activeDay: activeDay, onDaySelected: onDaySelected),
    transitionBuilder: (context, animation, _, child) => ScaleTransition(
      scale: Tween<double>(
        begin: 0.95,
        end: 1,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
      child: FadeTransition(opacity: animation, child: child),
    ),
  );
}

class _JumpDialog extends StatelessWidget {
  const _JumpDialog({required this.activeDay, required this.onDaySelected});

  final String activeDay;
  final ValueChanged<String> onDaySelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: const SizedBox.expand(),
          ),
        ),
        Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 340,
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width - 32,
              ),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: StitchColors.pink100),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 30,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Jump to Date',
                        style: AppTypography.titleMedium.copyWith(
                          color: palette.textStrong,
                        ),
                      ),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: palette.isDark
                                  ? palette.secondary
                                  : StitchColors.gray100,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.close,
                              size: 12,
                              color: palette.isDark
                                  ? palette.textMuted
                                  : StitchColors.gray400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 12, bottom: 12),
                    padding: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: palette.border)),
                    ),
                    child: Text(
                      'Select any day this week to inspect timetable routine:',
                      style: AppTypography.routineCardMeta.copyWith(
                        color: palette.isDark
                            ? palette.textMuted
                            : StitchColors.gray500,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    children: [
                      for (final key in RoutineData.dayOrder)
                        _QuickDayButton(
                          dayKey: key,
                          selected: key == activeDay,
                          onTap: () => onDaySelected(key),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: palette.border)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: palette.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Done',
                                style: AppTypography.routineActionLabel
                                    .copyWith(color: palette.onPrimary),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickDayButton extends StatelessWidget {
  const _QuickDayButton({
    required this.dayKey,
    required this.selected,
    required this.onTap,
  });

  final String dayKey;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: selected
                ? palette.primary
                : (palette.isDark ? palette.surface : StitchColors.gray50),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected
                  ? palette.primary
                  : (palette.isDark ? palette.border : StitchColors.gray100),
            ),
          ),
          child: Column(
            children: [
              Text(
                dayKey.toUpperCase(),
                style: AppTypography.routineDayKey.copyWith(
                  color: selected
                      ? palette.onPrimary.withValues(alpha: 0.80)
                      : palette.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${RoutineData.dateNumbers[dayKey]}',
                style: AppTypography.routineDateNumber.copyWith(
                  color: selected ? palette.onPrimary : palette.textStrong,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
