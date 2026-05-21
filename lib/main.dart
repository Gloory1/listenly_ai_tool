import 'package:flutter/material.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';
import '3_app/pages/dashboard_page.dart';
import 'core/theme/app_theme.dart';
import 'core/di/service_locator.dart';
import '3_app/state/settings_signals.dart';
import '3_app/state/metadata_signals.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  JustAudioMediaKit.ensureInitialized();
  await initServiceLocator();

  // Load configuration and metadata immediately on launch
  settingsState.loadConfig();
  metadataState.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Listenly AI Tool',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const DashboardPage(),
    );
  }
}
