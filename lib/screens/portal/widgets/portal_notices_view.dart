import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../portal_data.dart';
import 'portal_notice_card.dart';

/// Home tab: notices toolbar, inline search, category pills, notice list and
/// the friendly empty state from the reference.
class PortalNoticesView extends StatelessWidget {
  const PortalNoticesView({
    super.key,
    required this.filter,
    required this.query,
    required this.searchOpen,
    required this.unreadCount,
    required this.searchController,
    required this.readIds,
    required this.onToggleSearch,
    required this.onQueryChanged,
    required this.onClearSearch,
    required this.onFilterChanged,
    required this.onReset,
    required this.onNoticeTap,
  });

  final String filter;
  final String query;
  final bool searchOpen;
  final int unreadCount;
  final TextEditingController searchController;
  final Set<int> readIds;
  final VoidCallback onToggleSearch;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<String> onFilterChanged;
  final VoidCallback onReset;
  final ValueChanged<int> onNoticeTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final visible = PortalData.notices
        .where((notice) => notice.matches(filter, query))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      children: [
        _Toolbar(
          unreadCount: unreadCount,
          palette: palette,
          onSearchTap: onToggleSearch,
        ),
        if (searchOpen) ...[
          const SizedBox(height: 12),
          _SearchField(
            controller: searchController,
            query: query,
            palette: palette,
            onChanged: onQueryChanged,
            onClear: onClearSearch,
          ),
        ],
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final entry in PortalData.filters) ...[
                _FilterPill(
                  label: entry.$2,
                  count: _countFor(entry.$1),
                  active: entry.$1 == filter,
                  palette: palette,
                  onTap: () => onFilterChanged(entry.$1),
                ),
                if (entry != PortalData.filters.last) const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (visible.isEmpty)
          _EmptyState(palette: palette, onReset: onReset)
        else
          Column(
            children: [
              for (var i = 0; i < visible.length; i++) ...[
                PortalNoticeCard(
                  notice: visible[i],
                  unread: visible[i].unread && !readIds.contains(visible[i].id),
                  onTap: () => onNoticeTap(visible[i].id),
                ),
                if (i != visible.length - 1) const SizedBox(height: 12),
              ],
            ],
          ),
      ],
    );
  }

  int _countFor(String key) {
    if (key == 'all') return PortalData.notices.length;
    if (key == 'Urgent') {
      return PortalData.notices.where((notice) => notice.urgent).length;
    }
    return PortalData.notices.where((notice) => notice.category == key).length;
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.unreadCount,
    required this.palette,
    required this.onSearchTap,
  });

  final int unreadCount;
  final AppPalette palette;
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: palette.portalFixed,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.campaign, size: 18, color: palette.portalOnFixed),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Campus Notices',
                style: AppTypography.portalSectionTitle.copyWith(
                  color: palette.textStrong,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                '${PortalData.notices.length} announcements • '
                '$unreadCount unread',
                style: AppTypography.portalMeta.copyWith(
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: palette.portalContainer,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            onTap: onSearchTap,
            customBorder: const CircleBorder(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: palette.border),
                boxShadow: AppShadows.card,
              ),
              child: Icon(Icons.search, size: 20, color: palette.textMuted),
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.query,
    required this.palette,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String query;
  final AppPalette palette;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: palette.portalContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          Icon(Icons.search, size: 20, color: palette.textMuted),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              autofocus: true,
              style: AppTypography.portalMeta.copyWith(
                color: palette.textStrong,
              ),
              decoration: InputDecoration(
                hintText: 'Search notices by title or keyword...',
                hintTextDirection: TextDirection.ltr,
                hintStyle: AppTypography.portalMeta.copyWith(
                  color: StitchColors.slate400,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (query.isNotEmpty) ...[
            const SizedBox(width: 6),
            Material(
              color: palette.portalChip,
              borderRadius: BorderRadius.circular(999),
              child: InkWell(
                onTap: onClear,
                customBorder: const CircleBorder(),
                child: const SizedBox(
                  width: 24,
                  height: 24,
                  child: Icon(
                    Icons.close,
                    size: 16,
                    color: StitchColors.slate500,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.count,
    required this.active,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? palette.primary : palette.portalContainer,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: active ? null : Border.all(color: palette.border),
            boxShadow: AppShadows.card,
          ),
          child: Text(
            '$label ($count)',
            style: AppTypography.portalPill.copyWith(
              color: active ? palette.onPrimary : palette.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.palette, required this.onReset});

  final AppPalette palette;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      decoration: BoxDecoration(
        color: palette.portalContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: palette.portalFixed,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.notifications_off_outlined,
              size: 28,
              color: palette.portalOnFixed,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'No matching notices',
            style: AppTypography.portalSectionTitle.copyWith(
              color: palette.textStrong,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Try adjusting your search keyword or switching to another '
            'category.',
            textAlign: TextAlign.center,
            style: AppTypography.portalMeta.copyWith(color: palette.textMuted),
          ),
          const SizedBox(height: 16),
          Material(
            color: palette.primary,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              onTap: onReset,
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: Text(
                  'Show All Notices',
                  style: AppTypography.portalPill.copyWith(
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
