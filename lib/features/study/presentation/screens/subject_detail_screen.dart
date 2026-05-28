import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/study_provider.dart';

class SubjectDetailScreen extends StatelessWidget {
  final StudySubject subject;
  const SubjectDetailScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildActions(context),
                  const SizedBox(height: 32),
                  const Text('CHAPTERS', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5)),
                  const SizedBox(height: 16),
                  _buildChapterItem(context, '1. Atmosphere', true),
                  _buildChapterItem(context, '2. Pressure Systems', true),
                  _buildChapterItem(context, '3. Clouds & Precipitation', false),
                  _buildChapterItem(context, '4. Thunderstorms', false, isLocked: true),
                  const SizedBox(height: 40),
                  _buildAIButton(context),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppColors.background,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          alignment: Alignment.center,
          children: [
            Container(color: AppColors.primary.withOpacity(0.1)),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Text(subject.title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${(subject.progress * 100).toInt()}% Progress', style: const TextStyle(color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _actionItem(Icons.play_circle_outline, 'Lessons'),
        _actionItem(Icons.help_outline, 'Quiz'),
        _actionItem(Icons.style_outlined, 'Cards'),
      ],
    );
  }

  Widget _actionItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _buildChapterItem(BuildContext context, String title, bool isCompleted, {bool isLocked = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isCompleted ? AppColors.primary.withOpacity(0.3) : AppColors.border),
      ),
      child: Row(
        children: [
          Icon(
            isLocked ? Icons.lock : (isCompleted ? Icons.check_circle : Icons.radio_button_unchecked),
            color: isLocked ? AppColors.textMuted : (isCompleted ? AppColors.primary : AppColors.textSecondary),
            size: 20,
          ),
          const SizedBox(width: 16),
          Text(title, style: TextStyle(color: isLocked ? AppColors.textMuted : Colors.white, fontWeight: FontWeight.w500)),
          const Spacer(),
          if (!isLocked) const Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 14),
        ],
      ),
    );
  }

  Widget _buildAIButton(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('AI Assistant is currently in maintenance. Please try again later.'), behavior: SnackBarBehavior.floating),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppColors.accentGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: const [
            Icon(Icons.bolt, color: Colors.white),
            SizedBox(width: 16),
            Text('Ask AIRMAN AI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Spacer(),
            Icon(Icons.arrow_forward, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
