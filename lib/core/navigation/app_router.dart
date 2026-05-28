import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/study/presentation/screens/study_subjects_screen.dart';
import '../../features/study/presentation/screens/subject_detail_screen.dart';
import '../../features/notes/presentation/screens/notes_screen.dart';
import '../../features/logbook/presentation/screens/logbook_screen.dart';
import '../../features/study/presentation/providers/study_provider.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/study',
      builder: (context, state) => const StudySubjectsScreen(),
    ),
    GoRoute(
      path: '/study-detail',
      builder: (context, state) {
        final subject = state.extra as StudySubject;
        return SubjectDetailScreen(subject: subject);
      },
    ),
    GoRoute(
      path: '/notes',
      builder: (context, state) => const NotesScreen(),
    ),
    GoRoute(
      path: '/logbook',
      builder: (context, state) => const LogbookScreen(),
    ),
  ],
);
