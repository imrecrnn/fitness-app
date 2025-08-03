import 'package:flutter/material.dart';
import 'design_system.dart';
import 'splash_screen.dart';
import 'welcome_screen.dart';
import 'welcome_2_screen.dart';

import 'home_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'verify_account_screen.dart';
import 'forgot_password_screen.dart';
import 'favorite_selection_screen.dart';
import 'age_selection_screen.dart';
import 'weight_input_screen.dart';
import 'goal_weight_screen.dart';
import 'height_input_screen.dart';
import 'fitness_level_screen.dart';
import 'goal_selection_screen.dart';
import 'get_started_screen.dart';
import 'categories_screen.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: FitnessDesignSystem.primaryGreen,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        // Design System Integration
        primaryColor: FitnessDesignSystem.primaryGreen,
        scaffoldBackgroundColor: FitnessDesignSystem.backgroundWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: FitnessDesignSystem.backgroundWhite,
          foregroundColor: FitnessDesignSystem.textPrimary,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: FitnessDesignSystem.primaryButtonStyle,
        ),
        textTheme: const TextTheme(
          headlineLarge: FitnessDesignSystem.heading1,
          headlineMedium: FitnessDesignSystem.heading2,
          headlineSmall: FitnessDesignSystem.heading3,
          bodyLarge: FitnessDesignSystem.bodyLarge,
          bodyMedium: FitnessDesignSystem.bodyMedium,
          bodySmall: FitnessDesignSystem.bodySmall,
          labelSmall: FitnessDesignSystem.caption,
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/welcome2': (context) => const Welcome2Screen(),

        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/verify': (context) => const VerifyAccountScreen(),
        '/forgot': (context) => const ForgotPasswordScreen(),
        '/favorite-selection': (context) => const FavoriteSelectionScreen(),
        '/age-selection': (context) => const AgeSelectionScreen(),
        '/weight-input': (context) => const WeightInputScreen(),
        '/goal-weight': (context) => const GoalWeightScreen(),
        '/height-input': (context) => const HeightInputScreen(),
        '/fitness-level': (context) => const FitnessLevelScreen(),
        '/goal-selection': (context) => const GoalSelectionScreen(),
        '/get-started': (context) => const GetStartedScreen(),
        '/categories': (context) => const CategoriesScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
