import 'package:flutter/material.dart';
import 'package:spendwise/app/app_router.dart';
import 'package:spendwise/shared/widgets/placeholder_tab_screen.dart';

class LoginScreen extends PlaceholderScreen {
  const LoginScreen({super.key, required super.title, required super.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 100),
            const SizedBox(height: 20),
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // final success = await authRepository.login(
                //   email: email,
                //   password: password,
                // );

                // if (success) {
                // Persist the valid session securely.
                appRouterNotifier.login();

                // GoRouter automatically redirects to dashboard.
                // }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
