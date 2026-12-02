import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import '../../core/widgets/floating_toast.dart';
import '../../core/widgets/sheet_parts.dart';
import 'homework_data.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/homework_classwork_card.dart';
import 'widgets/homework_date_navigator.dart';
import 'widgets/homework_header.dart';
import 'widgets/homework_status_filters.dart';
import 'widgets/homework_submission_sheet.dart';
import 'widgets/homework_task_card.dart';

/// Native Flutter re-engineering of the supplied “Homework & Classwork” Stitch
/// screen. Every visible string and all seven days come from [HomeworkData];
/// submission only mutates local state, exactly like the reference prototype.
class HomeworkScreen extends StatefulWidget {
  const HomeworkScreen({
    super.key,
    required this.onOpenHome,
    required this.onOpenRoutine,
    required this.onOpenNotices,
    required this.onOpenMore,
    this.onBack,
  });

  final VoidCallback onOpenHome;
  final VoidCallback onOpenRoutine;
  final VoidCallback onOpenNotices;
  final VoidCallback onOpenMore;

  /// Back arrow behaviour. Falls back to [onOpenHome] when omitted.
  final VoidCallback? onBack;

  @override
  State<HomeworkScreen> createState() => _HomeworkScreenState();
}

class _HomeworkScreenState extends State<HomeworkScreen> {
  int _selectedDay = HomeworkData.initialDay;
  HomeworkMode _mode = HomeworkMode.homework;
  HomeworkStatusFilter _filter = HomeworkStatusFilter.all;
  bool _searchOpen = false;
  String _query = '';
  final TextEditingController _searchController = TextEditingController();
  final Map<String, HomeworkTask> _submitted = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  HomeworkDay get _day => HomeworkData.days[_selectedDay]!;

  List<HomeworkTask> get _tasks {
    final base = _day.homework
        .map((task) => _submitted[task.id] ?? task)
        .toList(growable: false);
    if (_query.trim().isEmpty) return base;
    final q = _query.trim().toLowerCase();
    return base
        .where(
          (task) =>
              task.title.toLowerCase().contains(q) ||
              task.subject.toLowerCase().contains(q) ||
              task.description.toLowerCase().contains(q),
        )
        .toList(growable: false);
  }

  List<ClassworkItem> get _classwork {
    if (_query.trim().isEmpty) return _day.classwork;
    final q = _query.trim().toLowerCase();
    return _day.classwork
        .where(
          (item) =>
              item.title.toLowerCase().contains(q) ||
              item.subject.toLowerCase().contains(q) ||
              item.description.toLowerCase().contains(q),
        )
        .toList(growable: false);
  }

  Map<HomeworkStatusFilter, int> get _counts {
    final tasks = _tasks;
    return {
      HomeworkStatusFilter.all: tasks.length,
      HomeworkStatusFilter.pending: tasks
          .where((task) => task.status == HomeworkTaskStatus.pending)
          .length,
      HomeworkStatusFilter.submitted: tasks
          .where((task) => task.status == HomeworkTaskStatus.submitted)
          .length,
      HomeworkStatusFilter.evaluated: tasks
          .where((task) => task.status == HomeworkTaskStatus.evaluated)
          .length,
    };
  }

  List<HomeworkTask> get _visibleTasks {
    if (_filter == HomeworkStatusFilter.all) return _tasks;
    return _tasks.where((task) => task.status == _filter.status).toList();
  }

  void _stepDay(int delta) {
    final index = HomeworkData.dayOrder.indexOf(_selectedDay) + delta;
    if (index < 0 || index >= HomeworkData.dayOrder.length) return;
    setState(() {
      _selectedDay = HomeworkData.dayOrder[index];
      _filter = HomeworkStatusFilter.all;
    });
  }

  void _toggleSearch() {
    setState(() {
      _searchOpen = !_searchOpen;
      if (!_searchOpen) {
        _query = '';
        _searchController.clear();
      }
    });
  }

  void _onTaskTap(HomeworkTask task) {
    switch (task.status) {
      case HomeworkTaskStatus.pending:
        showHomeworkSubmissionSheet(
          context: context,
          task: task,
          onSubmitted: (submitted) =>
              setState(() => _submitted[task.id] = submitted),
        );
      case HomeworkTaskStatus.submitted:
        FloatingToast.show(context, 'This homework is already submitted.');
      case HomeworkTaskStatus.evaluated:
        showAppBottomSheet(
          context: context,
          title: 'Teacher Feedback',
          icon: Icons.workspace_premium_outlined,
          iconColor: StitchColors.emerald700,
          iconBackground: StitchColors.emerald50,
          content: _FeedbackContent(task: task),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.homeworkCanvas,
      resizeToAvoidBottomInset: true,
      body: Column(
          children: [
            HomeworkHeader(
              mode: _mode,
              homeworkCount: _counts[HomeworkStatusFilter.all] ?? 0,
              classworkCount: _day.classwork.length,
              onBack: widget.onBack ?? widget.onOpenHome,
              onModeChanged: (mode) => setState(() {
                _mode = mode;
                _filter = HomeworkStatusFilter.all;
              }),
              onSearchTap: _toggleSearch,
            ),
            if (_searchOpen)
              _SearchField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                onClose: _toggleSearch,
              ),
            Expanded(
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                behavior: HitTestBehavior.translucent,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    12,
                    AppSpacing.screenHorizontal,
                    24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HomeworkDateNavigator(
                        selectedDay: _selectedDay,
                        onDaySelected: (day) => setState(() {
                          _selectedDay = day;
                          _filter = HomeworkStatusFilter.all;
                        }),
                        onStep: _stepDay,
                      ),
                      const SizedBox(height: 12),
                      if (_mode == HomeworkMode.homework) ...[
                        HomeworkStatusFilters(
                          active: _filter,
                          counts: _counts,
                          onChanged: (filter) =>
                              setState(() => _filter = filter),
                        ),
                        const SizedBox(height: 14),
                        _ListHeading(
                          title: 'Assignments',
                          count: _visibleTasks.length,
                        ),
                        const SizedBox(height: 8),
                        if (_visibleTasks.isEmpty)
                          _EmptyState(
                            label: _query.isNotEmpty
                                ? 'No assignments match "$_query".'
                                : 'No ${_filter.label} homework for this day.',
                          )
                        else
                          for (final task in _visibleTasks) ...[
                            HomeworkTaskCard(
                              task: task,
                              onTap: () => _onTaskTap(task),
                            ),
                            const SizedBox(height: 12),
                          ],
                      ] else ...[
                        _ListHeading(
                          title: 'Classwork Board',
                          count: _classwork.length,
                        ),
                        const SizedBox(height: 8),
                        if (_classwork.isEmpty)
                          _EmptyState(
                            label: _query.isNotEmpty
                                ? 'No classwork matches "$_query".'
                                : 'No classwork recorded for this day.',
                          )
                        else
                          for (final item in _classwork) ...[
                            HomeworkClassworkCard(item: item),
                            const SizedBox(height: 12),
                          ],
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const AppBottomNav(),
          ],
        ),
    );
  }
}

extension on HomeworkStatusFilter {
  String get label => HomeworkData.filterLabel(this);

  HomeworkTaskStatus? get status => switch (this) {
    HomeworkStatusFilter.pending => HomeworkTaskStatus.pending,
    HomeworkStatusFilter.submitted => HomeworkTaskStatus.submitted,
    HomeworkStatusFilter.evaluated => HomeworkTaskStatus.evaluated,
    HomeworkStatusFilter.all => null,
  };
}

class _ListHeading extends StatelessWidget {
  const _ListHeading({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      children: [
        Text(
          title,
          style: AppTypography.homeworkEmptyTitle.copyWith(
            color: palette.textStrong,
          ),
        ),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
          decoration: BoxDecoration(
            color: palette.homeworkSoftTint,
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Text(
            '$count',
            style: AppTypography.homeworkPill.copyWith(color: palette.primary),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: palette.homeworkBorder),
      ),
      child: Column(
        children: [
          Icon(Icons.inbox_outlined, size: 32, color: palette.homeworkFaint),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.homeworkFooter.copyWith(
              color: palette.homeworkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClose,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      color: palette.homeworkHeaderBackground,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        0,
        AppSpacing.screenHorizontal,
        12,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTypography.homeworkFooter.copyWith(color: palette.onPrimary),
        decoration: InputDecoration(
          hintText: 'Search assignments or topics...',
          hintStyle: AppTypography.homeworkFooter.copyWith(
            color: StitchColors.homeworkCrimson100.withValues(alpha: 0.85),
          ),
          prefixIcon: Icon(Icons.search, size: 18, color: palette.onPrimary),
          suffixIcon: IconButton(
            icon: Icon(Icons.close, size: 18, color: palette.onPrimary),
            onPressed: onClose,
          ),
          filled: true,
          fillColor: palette.homeworkSwitcherBackground,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class _FeedbackContent extends StatelessWidget {
  const _FeedbackContent({required this.task});

  final HomeworkTask task;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SheetBadge(
          label: task.subject.toUpperCase(),
          color: task.visual.subjectForeground,
          background: task.visual.subjectBackground,
        ),
        const SizedBox(height: 10),
        Text(
          task.title,
          style: AppTypography.homeworkCardTitle.copyWith(
            color: palette.textStrong,
          ),
        ),
        const SizedBox(height: 8),
        SheetInfoRow(label: 'Result', value: task.statusText),
        SheetInfoRow(label: 'Evaluated', value: task.metaRight),
        const SizedBox(height: 12),
        if (task.teacherRemark != null) ...[
          Text(
            'TEACHER REMARK',
            style: AppTypography.homeworkModalLabel.copyWith(
              color: palette.primary,
            ),
          ),
          const SizedBox(height: 6),
          SheetTintedBox(
            color: palette.homeworkSoftTint,
            child: Text(
              '"${task.teacherRemark}"',
              style: AppTypography.homeworkModalBody.copyWith(
                color: palette.textPrimary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
