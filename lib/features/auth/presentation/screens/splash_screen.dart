import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:drcnsult/features/auth/domain/auth_provider.dart';
import 'package:drcnsult/core/constants/app_constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    debugPrint('🚀 Splash: Starting auth check...');

    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();

    // Initialize auth provider (loads user session)
    debugPrint('🚀 Splash: Initializing AuthProvider...');
    await authProvider.initialize();

    // Small delay for better UX
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    debugPrint('🚀 Splash: Auth check complete. Logged in: ${authProvider.isLoggedIn}');

    if (authProvider.isLoggedIn) {
      debugPrint('✅ Splash: Navigating to home');
      context.go('/home');
    } else {
      debugPrint('ℹ️ Splash: Navigating to login');
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.medical_services_rounded,
              size: 100,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 24),
            Text(
              AppConstants.appName,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your Health Companion',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
