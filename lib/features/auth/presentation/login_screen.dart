import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/features/auth/presentation/auth_controller.dart';
import 'package:tenten/shared/widgets/primary_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(authControllerProvider).isLoading;
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          PrimaryButton(
            label: 'Continue with Apple',
            onPressed: loading ? null : () => ref.read(authControllerProvider.notifier).signInApple(),
            icon: Icons.apple,
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Continue with Google',
            onPressed: loading ? null : () => ref.read(authControllerProvider.notifier).signInGoogle(),
            icon: Icons.g_mobiledata,
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Continue with TikTok (mock)',
            onPressed: null,
            icon: Icons.music_note,
          ),
          const SizedBox(height: 20),
          TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Continue with email',
            onPressed: loading
                ? null
                : () => ref.read(authControllerProvider.notifier).signInEmail(email.text.trim(), password.text),
          ),
        ],
      ),
    );
  }
}
