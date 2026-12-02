import 'dart:async';

import 'package:flutter/material.dart';

import '../design_system.dart';
import '../theme/theme_controller.dart';

/// Native equivalent of the Stitch `#action-toast`: a small centred pill
/// 56px from the top that fades away after 2.2 seconds. A single shared entry
/// keeps rapid consecutive actions from stacking toasts.
final class FloatingToast {
  FloatingToast._();

  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    BuildContext context,
    String message, {
    String icon = '✓',
    bool bottom = false,

    /// Optional two-line variant used by the Homework submission reference,
    /// whose toast has a title and a description instead of a single pill.
    String? title,
    String? description,
  }) {
    dismiss();

    final overlay = Overlay.of(context, rootOverlay: true);
    final entry = OverlayEntry(
      builder: (context) {
        final palette = AppColors.of(context);
        return Positioned(
          top: bottom ? null : 56,
          bottom: bottom ? 96 : null,
          left: 0,
          right: 0,
          child: Align(
            alignment: bottom ? Alignment.bottomCenter : Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.92,
              ),
              child: Material(
                color: Colors.transparent,
                child: title == null
                    ? Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: palette.isDark
                              ? palette.surface
                              : StitchColors.slate900At90,
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                          boxShadow: AppShadows.routineToast,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(icon, style: const TextStyle(fontSize: 14)),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                message,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.activitiesCardMeta
                                    .copyWith(
                                      color: palette.isDark
                                          ? palette.textPrimary
                                          : Colors.white,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: palette.isDark
                              ? palette.surface
                              : StitchColors.slate900At90,
                          borderRadius: BorderRadius.circular(AppRadii.lg),
                          boxShadow: AppShadows.routineToast,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: StitchColors.homeworkEmerald500,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  icon,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    title,
                                    style: AppTypography.homeworkDateTitle
                                        .copyWith(color: Colors.white),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    description ?? message,
                                    style: AppTypography.homeworkMeta.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: 0.85,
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
          ),
        );
      },
    );

    overlay.insert(entry);
    _entry = entry;
    _timer = Timer(const Duration(milliseconds: 2200), dismiss);
  }

  static void dismiss() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}
