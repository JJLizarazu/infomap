import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:info/config/theme.dart';
import 'package:info/screens/home_screen.dart';
import 'package:info/screens/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final prefs = await SharedPreferences.getInstance();
  final bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

  runApp(InfoMapApp(startScreen: seenOnboarding ? const HomeScreen() : const OnboardingScreen()));
}

class InfoMapApp extends StatelessWidget {
  final Widget startScreen;

  const InfoMapApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'InfoMap Cochabamba',
      theme: AppTheme.lightTheme,
      home: startScreen,
    );
  }
}