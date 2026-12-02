import 'package:flutter/material.dart';


import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'events_data.dart';
import 'widgets/event_card.dart';
import 'widgets/event_detail_sheet.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/events_filter_bar.dart';
import 'widgets/events_header.dart';
import 'widgets/featured_event_card.dart';

/// Native Flutter re-engineering of the Guras EMS Events Stitch reference.
class EventsScreen extends StatefulWidget {
  const EventsScreen({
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
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _category = 'all';
  String _query = '';
  bool _searchOpen = false;
  final Set<String> _registered = <String>{};
  final Map<String, int> _attendees = <String, int>{};

  @override
  void dispose() {
    _searchController.dispose();
    FloatingToast.dismiss();
    super.dispose();
  }

  bool _matches(EventItem event) {
    if (_category != 'all' && event.category != _category) return false;
    return _query.isEmpty || event.searchableText.contains(_query);
  }

  EventItem get _featured =>
      EventsData.items.firstWhere((event) => event.id == EventsData.featuredId);

  List<EventItem> get _listEvents => EventsData.items
      .where((event) => event.id != EventsData.featuredId && _matches(event))
      .toList();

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
      _category = 'all';
      _query = '';
      _searchController.clear();
    });
  }

  void _openEvent(EventItem event) {
    showEventDetailSheet(
      context: context,
      event: event,
      registered: _registered.contains(event.id),
      attendees: _attendees[event.id] ?? event.attendees,
      onRegistrationChanged: (registered) {
        setState(() {
          if (registered) {
            _registered.add(event.id);
          } else {
            _registered.remove(event.id);
          }
          _attendees[event.id] =
              (_attendees[event.id] ?? event.attendees) + (registered ? 1 : -1);
        });
        FloatingToast.show(
          context,
          registered
              ? 'You have registered for ${event.title}!'
              : 'Registration canceled for ${event.title}',
          icon: registered ? '✓' : 'ℹ',
        );
      },
      onAddToCalendar: () => FloatingToast.show(
        context,
        'Saved "${event.title}" to device calendar!',
        icon: '📅',
      ),
      onShare: () => FloatingToast.show(
        context,
        'Event link copied to clipboard!',
        icon: '🔗',
      ),
      onContact: () =>
          FloatingToast.show(context, 'Contact: ${event.email}', icon: '✉'),
    );
  }


  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final list = _listEvents;
    final showFeatured = _matches(_featured);
    final showEmpty = list.isEmpty && !showFeatured;

    return Scaffold(
      backgroundColor: palette.eventsBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EventsHeader(
            searchOpen: _searchOpen,
            query: _query,
            controller: _searchController,
            onBack: widget.onBack,
            onSearchToggle: _toggleSearch,
            onQueryChanged: (value) =>
                setState(() => _query = value.toLowerCase().trim()),
            onClearSearch: () {
              _searchController.clear();
              setState(() => _query = '');
            },
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              children: [
                EventsFilterBar(
                  activeKey: _category,
                  onChanged: (key) => setState(() => _category = key),
                ),
                const SizedBox(height: 16),
                if (showFeatured) ...[
                  FeaturedEventCard(
                    event: _featured,
                    registered: _registered.contains(_featured.id),
                    onTap: () => _openEvent(_featured),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Upcoming Events',
                        style: AppTypography.eventsSectionTitle.copyWith(
                          color: palette.eventsInk,
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _resetFilters,
                        borderRadius: BorderRadius.circular(6),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View All',
                                style: AppTypography.eventsMeta.copyWith(
                                  color: palette.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 2),
                              Icon(
                                Icons.arrow_forward,
                                size: 14,
                                color: palette.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (showEmpty)
                  _EmptyState(onReset: _resetFilters, palette: palette)
                else
                  Column(
                    children: [
                      for (var i = 0; i < list.length; i++) ...[
                        EventCard(
                          event: list[i],
                          registered: _registered.contains(list[i].id),
                          onTap: () => _openEvent(list[i]),
                        ),
                        if (i != list.length - 1) const SizedBox(height: 10),
                      ],
                    ],
                  ),
                const SizedBox(height: 16),
                _NoticeBanner(palette: palette),
              ],
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onReset, required this.palette});

  final VoidCallback onReset;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border.all(color: palette.eventsBorder),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: StitchColors.rose50,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.event_busy, size: 24, color: palette.primary),
          ),
          const SizedBox(height: 8),
          Text(
            'No events matched',
            style: AppTypography.eventsSectionTitle.copyWith(
              color: palette.eventsInk,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Try another category or search term.',
            style: AppTypography.eventsMetaSmall.copyWith(
              color: palette.eventsFaint,
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: palette.primary,
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              onTap: onReset,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Text(
                  'Reset Filters',
                  style: AppTypography.eventsButton.copyWith(
                    color: palette.onPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoticeBanner extends StatelessWidget {
  const _NoticeBanner({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.eventsSoft,
        border: Border.all(color: StitchColors.rose100),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.error, size: 20, color: palette.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Event Participation Notice',
                  style: AppTypography.eventsSectionTitle.copyWith(
                    color: palette.eventsInk,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Attendance is mandatory for registered students. Parents are '
                  'welcome to attend the final session on Dec 10.',
                  style: AppTypography.eventsMetaSmall.copyWith(
                    color: palette.eventsMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
