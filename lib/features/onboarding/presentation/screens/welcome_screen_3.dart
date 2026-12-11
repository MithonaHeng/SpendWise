import 'package:flutter/material.dart';
import 'package:spendwise/app/app_router.dart';
import 'package:spendwise/core/storage/app_storage.dart';

class WelcomeScreen3 extends StatelessWidget {
  const WelcomeScreen3({super.key});

  Future<void> _getStarted(BuildContext context) async {
    await AppStorage.completeOnboarding();
    appRouterNotifier.completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.savings_outlined,
                size: 120,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 40),
              Text(
                'Save More, Stress Less',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                'Set budgets, achieve your financial goals and build better money habits.',
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _getStarted(context),
                  child: const Text('Get Started'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> saveOnboardingStatus(bool bool) async {}
}
