import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_router.dart';
import 'features/notes/data/models/note_model.dart';
import 'features/notes/presentation/providers/notes_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for Offline Persistence (Assessment Priority)
  await Hive.initFlutter();
  
  // Register Adapters
  Hive.registerAdapter(NoteModelAdapter());
  Hive.registerAdapter(NoteSyncStatusAdapter());

  final container = ProviderContainer();
  await container.read(noteServiceProvider).init();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const TogaApp(),
    ),
  );
}

class TogaApp extends StatelessWidget {
  const TogaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TOGA — AIRMAN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,
    );
  }
}
