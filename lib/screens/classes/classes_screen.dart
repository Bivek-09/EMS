import 'package:flutter/material.dart';


import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'classes_data.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/classes_header.dart';
import 'widgets/classes_view.dart';
import 'widgets/segmented_tabs.dart';
import 'widgets/subject_detail_sheet.dart';
import 'widgets/subjects_view.dart';

/// Native Flutter re-engineering of the "Classes And Subjects" Stitch screen.
///
/// Two segmented panels — My Subjects and My Class — share one fixed crimson
/// header and one fixed bottom bar. All static content comes from
/// [ClassesData]; every style comes from the central design system.
class ClassesScreen extends StatefulWidget {
  const ClassesScreen({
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
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  final TextEditingController _searchController = TextEditingController();

  int _panel = 0;
  bool _searchOpen = false;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    FloatingToast.dismiss();
    super.dispose();
  }

  List<ClassSubject> get _visibleSubjects {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return ClassesData.subjects;
    return ClassesData.subjects.where((subject) {
      return '${subject.cardTitle} ${subject.name} ${subject.code} '
              '${subject.teacher} ${subject.topics}'
          .toLowerCase()
          .contains(query);
    }).toList();
  }

  void _toggleSearch() {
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

  void _openSubject(ClassSubject subject) {
    showSubjectDetailSheet(
      context: context,
      subject: subject,
      onDownload: () => FloatingToast.show(
        context,
        'Syllabus PDF downloaded successfully',
        icon: '✓',
        bottom: true,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClassesHeader(
            onBack: widget.onBack,
            onSearch: _toggleSearch,
            onMenu: () => FloatingToast.show(
              context,
              'Class 10 • Academic Session 2082–83 BS',
              icon: 'ℹ',
            ),
            onProfile: () =>
                FloatingToast.show(context, 'Signed in as Student', icon: '👤'),
          ),
          if (_searchOpen)
            _InlineSearch(
              controller: _searchController,
              query: _query,
              palette: palette,
              onChanged: (value) => setState(() => _query = value),
              onClear: () {
                _searchController.clear();
                setState(() => _query = '');
              },
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedTabs(
                    selectedIndex: _panel,
                    subjectCount: ClassesData.subjects.length,
                    onChanged: (index) => setState(() => _panel = index),
                  ),
                  const SizedBox(height: 24),
                  if (_panel == 0)
                    SubjectsView(
                      subjects: _visibleSubjects,
                      onSubjectTap: _openSubject,
                    )
                  else
                    const ClassesView(),
                ],
              ),
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

class _InlineSearch extends StatelessWidget {
  const _InlineSearch({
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
      color: palette.primary,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTypography.classesLabelLg.copyWith(
          color: palette.classesFixedText,
        ),
        decoration: InputDecoration(
          hintText: 'Search subjects, teachers or codes…',
          hintStyle: AppTypography.classesBodySm.copyWith(
            color: palette.classesVariant,
          ),
          prefixIcon: Icon(Icons.search, size: 20, color: palette.primary),
          suffixIcon: query.isEmpty
              ? null
              : IconButton(
                  onPressed: onClear,
                  icon: Icon(Icons.close, size: 18, color: palette.primary),
                ),
          filled: true,
          fillColor: palette.classesLowest,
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
