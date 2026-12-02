import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import 'home_data.dart';
import 'home_sheets.dart';
import 'widgets/home_overview_cards.dart';
import 'widgets/important_notice.dart';
import 'widgets/quick_actions.dart';
import 'widgets/student_greeting_card.dart';
import 'widgets/todays_classes.dart';

/// Tab View 1 — Home. This is the default and primary Stitch screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenProfile,
    required this.onOpenAlerts,
    required this.onOpenDestination,
  });

  /// Opens the existing student Profile screen from the greeting card.
  final VoidCallback onOpenProfile;
  final VoidCallback onOpenAlerts;

  /// Every quick-action icon dispatches its real app destination here. No mock
  /// detail sheets are opened from the dashboard icons.
  final ValueChanged<DashboardDestination> onOpenDestination;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        14, // 100px header + 14px = the design's pt-[114px]
        AppSpacing.screenHorizontal,
        32, // 64px bottom nav + 32px = the design's pb-[96px]
      ),
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StudentGreetingCard(
                  onProfileTap: onOpenProfile,
                  onBadgeTap: () => _openSheet(
                    context: context,
                    title: 'Verified Student Status',
                    icon: Icons.verified_outlined,
                    content: HomeSheetContents.verified(context),
                  ),
                ),
                const SizedBox(height: AppSpacing.section),
                HomeOverviewCards(onOpenDestination: onOpenDestination),
                const SizedBox(height: AppSpacing.section),
                QuickActions(
                  onActionTap: (index) => onOpenDestination(
                    HomeData.quickActions[index].destination,
                  ),
                ),
                const SizedBox(height: AppSpacing.section),
                TodaysClasses(
                  onClassTap: (index) => _openSheet(
                    context: context,
                    title: index == 0
                        ? 'Period 1: Mathematics'
                        : 'Period 2: English Literature',
                    icon: index == 0
                        ? Icons.calculate_outlined
                        : Icons.menu_book_outlined,
                    content: HomeSheetContents.classDetail(context, index),
                  ),
                ),
                const SizedBox(height: AppSpacing.section),
                ImportantNotice(
                  onNoticeTap: () => _openSheet(
                    context: context,
                    title: HomeData.noticeTitle,
                    icon: Icons.campaign_outlined,
                    content: HomeSheetContents.noticeDetail(context),
                  ),
                  onViewAllTap: () =>
                      onOpenDestination(DashboardDestination.notices),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openSheet({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    showAppBottomSheet(
      context: context,
      title: title,
      icon: icon,
      content: content,
    );
  }
}
