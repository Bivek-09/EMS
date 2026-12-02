import 'package:flutter/material.dart';


import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import '../../core/widgets/app_screen_bar.dart';
import '../../core/widgets/floating_toast.dart';
import 'portal_data.dart';
import 'widgets/portal_account_view.dart';
import 'widgets/portal_alerts_view.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/portal_more_view.dart';
import 'widgets/portal_notice_detail_sheet.dart';
import 'widgets/portal_notices_view.dart';

/// Native Flutter re-engineering of the Guras EMS Student Portal reference:
/// one fixed header, four independently scrollable tab views and one bottom
/// bar. Only colour roles react to theme changes.
class PortalScreen extends StatefulWidget {
  const PortalScreen({
    super.key,
    this.onBack,
    required this.onOpenActivities,
  });

  final VoidCallback? onBack;
  final VoidCallback onOpenActivities;

  @override
  State<PortalScreen> createState() => _PortalScreenState();
}

class _PortalScreenState extends State<PortalScreen> {
  static const List<String> _subtitles = ['Notices', 'Profile', 'Alerts', 'Menu'];

  final TextEditingController _searchController = TextEditingController();
  final Set<int> _readNotices = <int>{};

  int _tab = 0;
  String _filter = 'all';
  String _query = '';
  bool _searchOpen = false;
  bool _showNotificationDots = true;

  @override
  void dispose() {
    _searchController.dispose();
    FloatingToast.dismiss();
    super.dispose();
  }

  int get _unreadCount => PortalData.notices
      .where((notice) => notice.unread && !_readNotices.contains(notice.id))
      .length;

  void _selectTab(int index) {
    setState(() {
      _tab = index;
      // The reference clears both notification dots on the Alerts tab.
      if (index == 2) _showNotificationDots = false;
    });
  }

  void _toggleSearch() {
    setState(() {
      _searchOpen = !_searchOpen;
      if (!_searchOpen) {
        _searchController.clear();
        _query = '';
      }
    });
  }

  void _resetFilters() {
    setState(() {
      _filter = 'all';
      _query = '';
      _searchController.clear();
    });
  }

  void _openNotice(int id) {
    final notice = PortalData.notices.firstWhere((item) => item.id == id);
    setState(() => _readNotices.add(id));

    showPortalNoticeSheet(
      context: context,
      notice: notice,
      onDownload: () => FloatingToast.show(
        context,
        'Downloading ${notice.attachment}...',
        icon: '↓',
        bottom: true,
      ),
      onAcknowledge: () => FloatingToast.show(
        context,
        'Notice acknowledged',
        icon: '✓',
        bottom: true,
      ),
    );
  }

  void _showIntegration(String title, String message) {
    showAppBottomSheet(
      context: context,
      title: title,
      icon: Icons.info_outline,
      content: Text(
        message,
        style: AppTypography.portalBody.copyWith(
          color: AppColors.of(context).textPrimary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.portalBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppScreenBar(
            title: _subtitles[_tab] == 'Menu' ? 'More' : _subtitles[_tab],
            showBack: true,
            onBack: widget.onBack,
            actions: [
              if (_tab == 2)
                AppScreenBarTextAction(
                  label: 'Mark all read',
                  onTap: () {
                    setState(() {
                      _showNotificationDots = false;
                      _readNotices.addAll(
                        PortalData.notices
                            .where((notice) => notice.unread)
                            .map((notice) => notice.id),
                      );
                    });
                    FloatingToast.show(
                      context,
                      'All notifications marked as read.',
                      icon: '✓',
                    );
                  },
                ),
              AppScreenBarIconButton(
                tooltip: _showNotificationDots
                    ? 'Notifications, unread alerts'
                    : 'Notifications',
                icon: Icons.notifications_outlined,
                showDot: _showNotificationDots,
                onTap: () => _selectTab(2),
              ),
            ],
          ),
          Expanded(
            child: IndexedStack(
              index: _tab,
              children: [
                PortalNoticesView(
                  filter: _filter,
                  query: _query,
                  searchOpen: _searchOpen,
                  unreadCount: _unreadCount,
                  searchController: _searchController,
                  readIds: _readNotices,
                  onToggleSearch: _toggleSearch,
                  onQueryChanged: (value) =>
                      setState(() => _query = value.toLowerCase().trim()),
                  onClearSearch: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                  onFilterChanged: (key) => setState(() => _filter = key),
                  onReset: _resetFilters,
                  onNoticeTap: _openNotice,
                ),
                PortalAccountView(
                  onFeeInvoices: () => _showIntegration(
                    'Fee Invoices & Dues',
                    'Fee records are cleared for the current academic year. '
                        'Detailed invoices will appear here once the finance '
                        'service is connected.',
                  ),
                ),
                PortalAlertsView(
                  onMarkAllRead: () {
                    setState(() {
                      _showNotificationDots = false;
                      _readNotices.addAll(
                        PortalData.notices
                            .where((notice) => notice.unread)
                            .map((notice) => notice.id),
                      );
                    });
                    FloatingToast.show(
                      context,
                      'All notifications marked as read.',
                      icon: '✓',
                    );
                  },
                ),
                PortalMoreView(onOpenActivities: widget.onOpenActivities),
              ],
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}
