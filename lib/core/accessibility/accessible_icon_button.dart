import 'package:flutter/material.dart';

import '../design_system.dart';

/// An icon button that is always discoverable to screen readers and always
/// has a comfortable touch target, without changing the surrounding layout.
///
/// Existing screens draw their own tinted icon containers; pass that container
/// as [child] to keep the exact visual while gaining a label and a 44px hit
/// area.
final class AccessibleIconButton extends StatelessWidget {
  const AccessibleIconButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.child,
    this.selected,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onTap;
  final Widget child;
  final bool? selected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      selected: selected,
      label: label,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: SizedBox(
          width: AppSpacing.touchTarget,
          height: AppSpacing.touchTarget,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: enabled ? onTap : null,
              borderRadius: BorderRadius.circular(AppRadii.sm),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}

/// Convenience for the app's custom bottom-navigation items.
Widget semanticallyLabeledNavItem({
  required String label,
  required bool selected,
  required Widget child,
}) {
  return Semantics(
    button: true,
    selected: selected,
    label: label,
    child: child,
  );
}

/// Hides purely decorative artwork (fake status bars, ambient circles, etc.)
/// from assistive technology.
Widget decorative(Widget child) => ExcludeSemantics(child: child);
