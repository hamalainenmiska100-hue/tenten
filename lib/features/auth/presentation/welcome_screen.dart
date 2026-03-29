import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenten/core/constants/app_colors.dart';
import 'package:tenten/shared/widgets/primary_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.red,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const Text('TenTen', style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              const Text('Real-time social voice', style: TextStyle(color: Colors.white70)),
              const Spacer(),
              PrimaryButton(label: 'Create account', onPressed: () => context.go('/login')),
              TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('Log in', style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
