import 'package:flutter/material.dart';
import 'package:study_more/bottom_navigation_screen.dart';
import 'core/di/injection.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyMora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF44C1B6)),
        useMaterial3: true,
      ),
      home: const BottomNavigationScreen(),
    );
  }
}
