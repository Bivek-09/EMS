import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../homework_data.dart';

/// The reference's `#submission-modal`: a 90vh native sheet with the task
/// summary, teacher instructions, reference attachments, an upload zone,
/// student remark field and sticky Cancel / Turn In actions.
Future<void> showHomeworkSubmissionSheet({
  required BuildContext context,
  required HomeworkTask task,
  required ValueChanged<HomeworkTask> onSubmitted,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close homework submission',
    barrierColor: const Color(0x990F172A),
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, _, _) =>
        _HomeworkSubmissionSheet(task: task, onSubmitted: onSubmitted),
    transitionBuilder: (context, animation, _, child) => SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
          .animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
              reverseCurve: Curves.easeIn,
            ),
          ),
      child: child,
    ),
  );
}

class _HomeworkSubmissionSheet extends StatefulWidget {
  const _HomeworkSubmissionSheet({
    required this.task,
    required this.onSubmitted,
  });

  final HomeworkTask task;
  final ValueChanged<HomeworkTask> onSubmitted;

  @override
  State<_HomeworkSubmissionSheet> createState() =>
      _HomeworkSubmissionSheetState();
}

class _HomeworkSubmissionSheetState extends State<_HomeworkSubmissionSheet> {
  final TextEditingController _remark = TextEditingController();
  bool _fileAttached = false;

  @override
  void dispose() {
    _remark.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => _fileAttached = true);
    final submitted = widget.task.asSubmitted();
    widget.onSubmitted(submitted);
    FloatingToast.show(
      context,
      'Homework submitted! Your file has been sent to the teacher.',
      icon: '✓',
      title: 'Homework submitted!',
      description: 'Your file has been sent to the teacher.',
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final task = widget.task;

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox.expand(),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.90,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadii.sheet),
                    topRight: Radius.circular(AppRadii.sheet),
                  ),
                  border: Border(top: BorderSide(color: palette.border)),
                  boxShadow: AppShadows.homeworkSheet,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Drag handle.
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Center(
                        child: Container(
                          width: 48,
                          height: 5,
                          decoration: BoxDecoration(
                            color: palette.isDark
                                ? StitchColors.slate600
                                : StitchColors.homeworkStone300,
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Submit Homework',
                                    style: AppTypography.homeworkModalTitle
                                        .copyWith(color: palette.textStrong),
                                  ),
                                ),
                                _CloseButton(
                                  onTap: () => Navigator.of(context).pop(),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: task.visual.subjectBackground,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    task.subject.toUpperCase(),
                                    style: AppTypography.homeworkBadge.copyWith(
                                      color: task.visual.subjectForeground,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: task.visual.statusBackground,
                                    borderRadius: BorderRadius.circular(
                                      AppRadii.pill,
                                    ),
                                    border: Border.all(
                                      color: task.visual.statusBorder,
                                    ),
                                  ),
                                  child: Text(
                                    task.statusText,
                                    style: AppTypography.homeworkStatusBadge
                                        .copyWith(
                                          color: task.visual.statusForeground,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              task.title,
                              style: AppTypography.homeworkCardTitle.copyWith(
                                color: palette.textStrong,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(
                                  Icons.schedule,
                                  size: 13,
                                  color: palette.homeworkMuted,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Deadline: ${task.statusText} • ${task.metaRight}',
                                  style: AppTypography.homeworkMeta.copyWith(
                                    color: palette.homeworkMuted,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _SectionLabel(
                              icon: Icons.menu_book_outlined,
                              label: 'Teacher Instructions',
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: palette.homeworkSoftTint,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: palette.homeworkBorder,
                                ),
                              ),
                              child: Text(
                                task.instructions,
                                style: AppTypography.homeworkModalBody.copyWith(
                                  color: palette.textPrimary,
                                ),
                              ),
                            ),
                            if (task.attachmentName != null) ...[
                              const SizedBox(height: 14),
                              _SectionLabel(
                                icon: Icons.attach_file,
                                label: 'Reference Attachments',
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: palette.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: palette.homeworkBorder,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.picture_as_pdf_outlined,
                                      size: 20,
                                      color: palette.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        task.attachmentName!,
                                        style: AppTypography.homeworkFooter
                                            .copyWith(
                                              color: palette.textStrong,
                                              fontWeight: FontWeight.w600,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Icon(
                                      Icons.download_outlined,
                                      size: 16,
                                      color: palette.primary,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 14),
                            _SectionLabel(
                              icon: Icons.upload_file_outlined,
                              label: 'Upload Your Solution',
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              decoration: BoxDecoration(
                                color: palette.homeworkSoftTint,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: palette.primary.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.cloud_upload_outlined,
                                    size: 28,
                                    color: palette.primary,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _fileAttached
                                        ? 'Homework_Attachment.pdf ready to submit'
                                        : 'Drop your homework files here',
                                    style: AppTypography.homeworkFooter
                                        .copyWith(
                                          color: palette.textPrimary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'PDF, DOCX, JPG or PNG (Max 20MB)',
                                    style: AppTypography.homeworkMeta.copyWith(
                                      color: palette.homeworkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () =>
                                        setState(() => _fileAttached = true),
                                    icon: const Icon(
                                      Icons.document_scanner_outlined,
                                      size: 16,
                                    ),
                                    label: const Text('Scan Pages'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: palette.primary,
                                      side: BorderSide(
                                        color: palette.primary.withValues(
                                          alpha: 0.35,
                                        ),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppRadii.md,
                                        ),
                                      ),
                                      textStyle: AppTypography.homeworkAction,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () =>
                                        setState(() => _fileAttached = true),
                                    icon: const Icon(
                                      Icons.folder_open_outlined,
                                      size: 16,
                                    ),
                                    label: const Text('Choose File'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: palette.primary,
                                      side: BorderSide(
                                        color: palette.primary.withValues(
                                          alpha: 0.35,
                                        ),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppRadii.md,
                                        ),
                                      ),
                                      textStyle: AppTypography.homeworkAction,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            _SectionLabel(
                              icon: Icons.edit_outlined,
                              label: 'Student Remark (Optional)',
                            ),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _remark,
                              maxLines: 2,
                              style: AppTypography.homeworkFooter.copyWith(
                                color: palette.textStrong,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Add a note for your teacher...',
                                hintStyle: AppTypography.homeworkFooter
                                    .copyWith(color: palette.homeworkFaint),
                                filled: true,
                                fillColor: palette.homeworkSoftTint,
                                contentPadding: const EdgeInsets.all(12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: palette.homeworkBorder,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: palette.homeworkBorder,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.fromLTRB(
                        20,
                        12,
                        20,
                        12 + MediaQuery.paddingOf(context).bottom,
                      ),
                      decoration: BoxDecoration(
                        color: palette.surface,
                        border: Border(
                          top: BorderSide(color: palette.homeworkDivider),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: palette.textMuted,
                                side: BorderSide(color: palette.border),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.md,
                                  ),
                                ),
                                textStyle: AppTypography.homeworkAction,
                              ),
                              child: const Text('Cancel'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: FilledButton.icon(
                              onPressed: _submit,
                              icon: const Icon(Icons.send_outlined, size: 15),
                              label: const Text('Turn In Homework'),
                              style: FilledButton.styleFrom(
                                backgroundColor: palette.primary,
                                foregroundColor: palette.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.md,
                                  ),
                                ),
                                textStyle: AppTypography.homeworkAction,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      children: [
        Icon(icon, size: 14, color: palette.primary),
        const SizedBox(width: 6),
        Text(
          label,
          style: AppTypography.homeworkModalLabel.copyWith(
            color: palette.textStrong,
          ),
        ),
      ],
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: palette.homeworkSoftTint,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.close, size: 16, color: palette.textMuted),
        ),
      ),
    );
  }
}
