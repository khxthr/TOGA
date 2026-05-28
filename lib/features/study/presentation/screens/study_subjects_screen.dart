import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/toga_widgets.dart';
import '../providers/study_provider.dart';

class StudySubjectsScreen extends ConsumerWidget {
  const StudySubjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectsAsync = ref.watch(studySubjectsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Study Subjects'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: TogaStateWrapper(
        isLoading: subjectsAsync.isLoading,
        errorMessage: subjectsAsync.hasError ? 'Failed to synchronize flight subjects' : null,
        onRetry: () => ref.refresh(studySubjectsProvider),
        isEmpty: subjectsAsync.value?.isEmpty ?? true,
        child: ListView.builder(
          padding: const EdgeInsets.all(24.0),
          itemCount: subjectsAsync.value?.length ?? 0,
          itemBuilder: (context, index) {
            final subject = subjectsAsync.value![index];
            return _buildSubjectCard(context, subject, index);
          },
        ),
      ),
    );
  }

  Widget _buildSubjectCard(BuildContext context, StudySubject subject, int index) {
    return FadeInLeft(
      delay: Duration(milliseconds: 100 * index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
        ),
        child: InkWell(
          onTap: () => context.push('/study-detail', extra: subject),
          child: Row(
            children: [
              _buildProgressIndicator(subject.progress),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(subject.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text('${subject.completedLessons} / ${subject.totalLessons} Lessons', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  TogaBadge(
                    label: subject.status,
                    color: subject.progress == 1.0 ? AppColors.success : (subject.progress == 0 ? AppColors.textMuted : AppColors.primary),
                  ),
                  const SizedBox(height: 8),
                  const Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 12),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(double progress) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 50,
          height: 50,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 4,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(progress == 1.0 ? AppColors.success : AppColors.primary),
          ),
        ),
        Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }
}
