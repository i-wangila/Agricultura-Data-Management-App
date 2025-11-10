import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/main_navigation.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'providers/app_state.dart';
import 'providers/auth_provider.dart';
import 'providers/activity_provider.dart';
import 'providers/task_provider.dart';
import 'providers/farm_records_provider.dart';
import 'providers/resources_provider.dart';
import 'providers/field_content_provider.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  // Load environment variables
  await dotenv.load(fileName: ".env");
  runApp(const BritaApp());
}

class BritaApp extends StatelessWidget {
  const BritaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ActivityProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => FarmRecordsProvider()),
        ChangeNotifierProvider(create: (_) => ResourcesProvider()),
        ChangeNotifierProvider(create: (_) => FieldContentProvider()),
      ],
      child: MaterialApp(
        title: 'Brita',
        theme: AppTheme.lightTheme,
        home: const OnboardingScreen(),
        routes: {
          '/onboarding': (context) => const OnboardingScreen(),
          '/main': (context) => const MainNavigation(),
        },
        debugShowCheckedModeBanner: false,
        supportedLocales: const [
          Locale('en', 'US'), // English
          Locale('sw', 'KE'), // Swahili (Kenya)
        ],
      ),
    );
  }
}
