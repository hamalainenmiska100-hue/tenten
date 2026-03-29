import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/features/auth/presentation/auth_controller.dart';
import 'package:tenten/features/profile/presentation/profile_controller.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final state = ref.watch(profileControllerProvider);
    final notifier = ref.read(profileControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('@${user?.displayName ?? user?.email ?? user?.uid ?? 'unknown'}'),
          const SizedBox(height: 12),
          SwitchListTile(
            value: state.availableToTalk,
            onChanged: notifier.setAvailable,
            title: const Text('Available to talk'),
          ),
          SwitchListTile(
            value: state.doNotDisturb,
            onChanged: notifier.setDnd,
            title: const Text('Do Not Disturb'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
            child: const Text('Logout'),
          )
        ],
      ),
    );
  }
}
