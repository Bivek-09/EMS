import 'package:flutter/material.dart';


import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'activities_data.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/activities_empty_state.dart';
import 'widgets/activities_filter_chips.dart';
import 'widgets/activities_header.dart';
import 'widgets/activity_card.dart';
import 'widgets/activity_detail_sheet.dart';

/// Native Flutter re-engineering of the Activities Stitch reference. It is
/// reachable from the legacy shell's "Sports & Clubs" entry; the launch screen
/// and all other screens stay intact.
class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onAccountTap,
    required this.onMoreTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onAccountTap;
  final VoidCallback onMoreTap;

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _activeFilter = 'all';
  String _query = '';
  bool _searchOpen = false;
  final Set<String> _registered = <String>{};

  @override
  void dispose() {
    _searchController.dispose();
    FloatingToast.dismiss();
    super.dispose();
  }

  List<ActivityItem> get _visibleItems {
    final query = _query.trim().toLowerCase();
    return ActivitiesData.items.where((item) {
      final matchesCategory =
          _activeFilter == 'all' || item.filterKey == _activeFilter;
      final matchesSearch =
          query.isEmpty || item.searchableText.contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _onSearchToggle() {
    setState(() {
      if (_searchOpen) {
        _searchOpen = false;
        _searchController.clear();
        _query = '';
      } else {
        _searchOpen = true;
      }
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _query = '';
    });
  }

  void _resetFilters() {
    setState(() {
      _activeFilter = 'all';
      _searchOpen = false;
      _searchController.clear();
      _query = '';
    });
  }

  void _openActivity(ActivityItem item) {
    showActivityDetailSheet(
      context: context,
      item: item,
      registered: _registered.contains(item.id),
      onRegistrationChanged: (registered) {
        setState(() {
          if (registered) {
            _registered.add(item.id);
          } else {
            _registered.remove(item.id);
          }
        });
        FloatingToast.show(
          context,
          registered
              ? 'Successfully registered for event!'
              : 'Registration cancelled',
          icon: registered ? '✓' : 'ℹ',
        );
      },
      onAddToCalendar: () => FloatingToast.show(
        context,
        'Event saved to device calendar',
        icon: '📅',
      ),
      onShare: () =>
          FloatingToast.show(context, 'Event details link copied!', icon: '🔗'),
      onCall: () => FloatingToast.show(
        context,
        'Contact ${item.coordinator} • ${item.coordinatorContact}',
        icon: '📞',
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final items = _visibleItems;

    return Scaffold(
      backgroundColor: palette.activitiesBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActivitiesHeader(
            onBack: widget.onBack,
            searchOpen: _searchOpen,
            query: _query,
            controller: _searchController,
            onSearchToggle: _onSearchToggle,
            onQueryChanged: (value) => setState(() => _query = value),
            onClearSearch: _clearSearch,
          ),
          ActivitiesFilterChips(
            activeKey: _activeFilter,
            onChanged: (key) => setState(() => _activeFilter = key),
          ),
          Expanded(
            child: items.isEmpty
                ? ActivitiesEmptyState(onReset: _resetFilters)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) => ActivityCard(
                      item: items[index],
                      onTap: () => _openActivity(items[index]),
                    ),
                  ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}
