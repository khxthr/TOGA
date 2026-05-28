import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // REQUIREMENT 2: UI components reactively listening to active state provider
    final authState = ref.watch(authProvider);

    return authState.when(
      data: (profile) => _buildDashboard(context, profile, false),
      loading: () => _buildDashboard(context, null, true),
      error: (err, stack) => Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: Text('Error: $err', style: const TextStyle(color: Colors.red))),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, CadetProfile? profile, bool isLoading) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Passing profile and loading state to components
              _buildHeader(context, profile, isLoading),
              const SizedBox(height: 32),
              _buildProgressCard(context, isLoading),
              const SizedBox(height: 24),
              _buildUpcomingFlight(context, isLoading),
              const SizedBox(height: 24),
              _buildLogbookSummary(context, isLoading),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      // REQUIREMENT 3: Lock/disable interactive elements explicitly while user profile state is loading
      bottomNavigationBar: _buildBottomNav(context, isLoading),
    );
  }

  Widget _buildHeader(BuildContext context, CadetProfile? profile, bool isLoading) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            Row(
              children: [
                if (isLoading)
                  _buildShimmerBlock(120, 24)
                else
                  Text(
                    profile?.name ?? 'Guest',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                  ),
                const SizedBox(width: 8),
                const Icon(Icons.verified, color: AppColors.primary, size: 20),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.school, color: AppColors.accent, size: 12),
                  const SizedBox(width: 4),
                  if (isLoading)
                    _buildShimmerBlock(150, 12)
                  else
                    Text(
                      '${profile?.course ?? 'N/A'} • ${profile?.role ?? 'N/A'}',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 10),
                    ),
                ],
              ),
            )
          ],
        ),
        if (isLoading)
          const CircleAvatar(radius: 24, backgroundColor: AppColors.surfaceVariant)
        else
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.surfaceVariant,
            backgroundImage: NetworkImage(profile?.profileImage ?? 'https://i.pravatar.cc/150'),
          ),
      ],
    );
  }

  Widget _buildShimmerBlock(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildProgressCard(BuildContext context, bool isLoading) {
    return FadeInUp(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppColors.border),
          gradient: LinearGradient(
            colors: [AppColors.surface, AppColors.surface.withOpacity(0.5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Overall Study Progress',
              style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: CircularProgressIndicator(
                        value: isLoading ? 0 : 0.64,
                        strokeWidth: 8,
                        backgroundColor: AppColors.border,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    ),
                    Text(
                      isLoading ? '--%' : '64%',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.trending_up, color: AppColors.success, size: 16),
                        SizedBox(width: 4),
                        Text(
                          '12% this week',
                          style: TextStyle(color: AppColors.success, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 16),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingFlight(BuildContext context, bool isLoading) {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Upcoming Flight',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.arrow_forward, color: AppColors.textSecondary, size: 16),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.flight_takeoff, color: AppColors.primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Cessna 172',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Navigation Exercise',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          Icon(Icons.calendar_today, color: AppColors.accent, size: 12),
                          SizedBox(width: 4),
                          Text('10 May 2026', style: TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                          SizedBox(width: 12),
                          Icon(Icons.access_time, color: AppColors.accent, size: 12),
                          SizedBox(width: 4),
                          Text('07:30 AM', style: TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                        ],
                      )
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogbookSummary(BuildContext context, bool isLoading) {
    return Row(
      children: [
        _buildSummaryItem('Total Hours', isLoading ? '--' : '42.5'),
        const SizedBox(width: 12),
        _buildSummaryItem('Dual', isLoading ? '--' : '6.2'),
        const SizedBox(width: 12),
        _buildSummaryItem('Solo', isLoading ? '--' : '36.3'),
      ],
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, bool isLoading) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // If isLoading, these could be disabled or shown with lower opacity
          _navItem(Icons.home_filled, 'Home', true, isLoading),
          _navItem(Icons.school, 'Study', false, isLoading),
          _navItem(Icons.auto_stories, 'Logbook', false, isLoading),
          _navItem(Icons.note_alt, 'Notes', false, isLoading),
          _navItem(Icons.menu, 'More', false, isLoading),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool isActive, bool isDisabled) {
    return InkWell(
      onTap: isDisabled ? null : () {
        // Navigation logic omitted for brevity as per original
      },
      child: Opacity(
        opacity: isDisabled ? 0.3 : 1.0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isActive ? AppColors.primary : AppColors.textMuted),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.primary : AppColors.textMuted,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
