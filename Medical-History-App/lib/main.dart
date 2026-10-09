import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/medical_provider.dart';
import 'screens/home_dashboard_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MedicalProvider()),
      ],
      child: const MedicalHistoryApp(),
    ),
  );
}

class MedicalHistoryApp extends StatelessWidget {
  const MedicalHistoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Medical History App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F9FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00288E),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1C30),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00288E),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeDashboardScreen(),
    );
  }
}
