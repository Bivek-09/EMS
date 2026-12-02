import 'package:flutter/material.dart';


import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import '../../core/widgets/floating_toast.dart';
import 'holidays_data.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/holidays_card.dart';
import 'widgets/holidays_context_banner.dart';
import 'widgets/holidays_detail_sheet.dart';
import 'widgets/holidays_empty_state.dart';
import 'widgets/holidays_filter_chips.dart';
import 'widgets/holidays_header.dart';
import 'widgets/holidays_quote.dart';

/// Native Flutter re-engineering of the Holidays Stitch reference. One fixed
/// header, one scrollable academic-calendar body and one bottom bar. Only
/// colour roles change when the app theme changes.
class HolidaysScreen extends StatefulWidget {
  const HolidaysScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onAccountTap,
    required this.onMoreTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onAccountTap;
  final VoidCallback onMoreTap;

  @override
  State<HolidaysScreen> createState() => _HolidaysScreenState();
}

class _HolidaysScreenState extends State<HolidaysScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _category = 'all';
  String _query = '';
  bool _searchOpen = false;

  @override
  void dispose() {
    _searchController.dispose();
    FloatingToast.dismiss();
    super.dispose();
  }

  List<HolidayItem> get _visibleItems => HolidaysData.items
      .where((item) => item.matches(_category, _query))
      .toList(growable: false);

  void _toggleSearch() {
    setState(() {
      _searchOpen = !_searchOpen;
      if (!_searchOpen) {
        _searchController.clear();
        _query = '';
      }
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _resetSearch() {
    _searchController.clear();
    setState(() {
      _query = '';
      _category = 'all';
    });
  }

  void _openHoliday(HolidayItem holiday, {String? descriptionOverride}) {
    showHolidayDetailSheet(
      context: context,
      holiday: holiday,
      descriptionOverride: descriptionOverride,
      onAddToCalendar: () => FloatingToast.show(
        context,
        'Holiday event saved to student device calendar.',
        bottom: true,
      ),
      onDownload: () => FloatingToast.show(
        context,
        'Downloading official school holiday circular PDF...',
        icon: '↓',
        bottom: true,
      ),
    );
  }

  void _showFilterSheet() {
    final palette = AppColors.of(context);
    showAppBottomSheet(
      context: context,
      title: 'Filter Calendar',
      icon: Icons.tune,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final filter in HolidaysData.filters)
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  setState(() => _category = filter.$1);
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Icon(
                        filter.$1 == 'all'
                            ? Icons.calendar_month_outlined
                            : filter.$1 == 'festivals'
                            ? Icons.celebration_outlined
                            : filter.$1 == 'vacations'
                            ? Icons.beach_access_outlined
                            : Icons.flag_outlined,
                        color: palette.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${filter.$2} (${filter.$3})',
                          style: AppTypography.holidaysLabel.copyWith(
                            color: palette.holidaysInk,
                          ),
                        ),
                      ),
                      if (filter.$1 == _category)
                        Icon(Icons.check, color: palette.primary),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final visible = _visibleItems;

    return Scaffold(
      backgroundColor: palette.holidaysCanvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HolidaysHeader(
            searchOpen: _searchOpen,
            searchController: _searchController,
            query: _query,
            onSearchChanged: (value) =>
                setState(() => _query = value.toLowerCase().trim()),
            onToggleSearch: _toggleSearch,
            onClearSearch: _clearSearch,
            onFilterTap: _showFilterSheet,
            onBack: widget.onBack,
            onProfileTap: widget.onAccountTap,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                HolidaysContextBanner(
                  onViewFeatured: () => _openHoliday(
                    HolidaysData.featured(),
                    descriptionOverride: HolidaysData.featuredModalDescription,
                  ),
                ),
                HolidaysFilterChips(
                  activeCategory: _category,
                  onChanged: (key) => setState(() => _category = key),
                ),
                _CalendarContextRow(palette: palette),
                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: HolidaysEmptyState(onReset: _resetSearch),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        for (var i = 0; i < visible.length; i++) ...[
                          HolidaysCard(
                            holiday: visible[i],
                            onTap: () => _openHoliday(visible[i]),
                          ),
                          if (i != visible.length - 1)
                            const SizedBox(height: 8),
                        ],
                      ],
                    ),
                  ),
                const HolidaysQuote(),
              ],
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

class _CalendarContextRow extends StatelessWidget {
  const _CalendarContextRow({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Row(
        children: [
          Icon(Icons.date_range, size: 18, color: palette.secondary),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              'Official School Calendar',
              style: AppTypography.holidaysLabel.copyWith(
                color: palette.holidaysInk,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              HolidaysData.calendarRange,
              style: AppTypography.holidaysSmall.copyWith(
                color: palette.holidaysOutline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
