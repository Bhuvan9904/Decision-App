import 'dart:async';
import 'package:flutter/material.dart';
import 'package:decision_app/screens/on_boarding_screen.dart';
import 'package:decision_app/screens/nav_screen.dart';
import 'package:hive/hive.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();

    // Start fade-in animation
    Timer(const Duration(milliseconds: 500), () {
      setState(() {
        _isVisible = true;
      });
    });

    // Navigate after splash delay
    Timer(const Duration(seconds: 4), () async {
      final box = await Hive.openBox('appBox');
      final isFirstLaunch = box.get('isFirstLaunch', defaultValue: true);

      if (mounted) {
        if (isFirstLaunch) {
          // First launch → show onboarding
          await box.put('isFirstLaunch', false);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const OnboardingScreen()),
          );
        } else {
          // Not first time → go to main screen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const NavScreen()),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade700,
      body: Center(
        child: AnimatedOpacity(
          opacity: _isVisible ? 1.0 : 0.0,
          duration: const Duration(seconds: 1),
          curve: Curves.easeIn,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.analytics_outlined,
                size: 100,
                color: Colors.white,
              ),
              const SizedBox(height: 24),
              Text(
                "F² Decision App",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                "Finance × Focus",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.orangeAccent.shade100,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
