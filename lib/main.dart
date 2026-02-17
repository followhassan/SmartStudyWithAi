import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/bottom_navigation_screen.dart';
import 'package:study_more/features/auth/forget_pass/forget_pass_binding.dart';
import 'package:study_more/features/auth/forget_pass/forget_pass_screen.dart';
import 'package:study_more/features/auth/login/login_binding.dart';
import 'package:study_more/features/auth/login/login_screen.dart';
import 'package:study_more/features/auth/signup/signup_binding.dart';
import 'package:study_more/features/auth/signup/signup_screen.dart';
import 'package:study_more/features/my_profile/profile_screen.dart';
import 'package:study_more/features/splash/onboarding_screen.dart';
import 'package:study_more/features/splash/splash_screen.dart';

import 'package:study_more/features/help_support/help_support_screen.dart';
import 'package:study_more/app/themes/app_theme.dart';

import 'app/bindings/initial_binding.dart';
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
    return GetMaterialApp(
      title: 'StudyMora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      initialBinding: InitialBinding(),
      initialRoute: '/splash',
      getPages: <GetPage<dynamic>>[
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/onboarding', page: () => const OnboardingScreen()),
        GetPage(name: '/my_profile', page: () => const ProfileScreen()),
        GetPage(
          name: '/login',
          page: () => const LoginView(),
          binding: LoginBinding(),
        ),
        GetPage(
          name: '/register',
          page: () => const RegisterView(),
          binding: RegisterBinding(),
        ),
        GetPage(
          name: '/resetpassview',
          page: () => const ResetPasswordView(),
          binding: ResetPasswordBinding(),
        ),
        GetPage(name: '/home', page: () => const BottomNavigationScreen()),
        GetPage(name: '/help', page: () => const HelpSupportScreen()),
      ],
    );
  }
}
