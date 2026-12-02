import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed crimson header for the Live Bus Tracker screen.
class TransportHeader extends StatelessWidget {
  const TransportHeader({super.key, required this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    
    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      padding: EdgeInsets.only(top: topInset),
      decoration: BoxDecoration(
        color: palette.feesHeaderBg,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(AppRadii.lg),
        ),
        boxShadow: AppShadows.feesHeader,
      ),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal,
          ),
          child: Row(
            children: [
              Material(
                color: Colors.transparent,
                child: IconButton(
                  tooltip: 'Back',
                  onPressed: () => onBack != null
                      ? onBack!()
                      : AppNavigation.handleBack(context),
                  icon: const Icon(Icons.arrow_back, size: 24),
                  color: palette.onPrimary,
                  constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                  padding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  'Live Bus Tracker',
                  style: AppTypography.feesTitle.copyWith(
                    color: palette.onPrimary,
                    fontSize: 18,
                    letterSpacing: -0.45,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: palette.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, size: 18, color: palette.onPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
