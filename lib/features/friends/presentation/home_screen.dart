import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tenten/core/constants/app_colors.dart';
import 'package:tenten/features/friends/presentation/friends_controller.dart';
import 'package:tenten/features/voice/presentation/voice_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final friendsAsync = ref.watch(friendsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('TenTen'),
        actions: [
          IconButton(onPressed: () => context.go('/profile'), icon: const Icon(Icons.person)),
        ],
      ),
      body: friendsAsync.when(
        data: (friends) => ListView.builder(
          itemCount: friends.length,
          itemBuilder: (context, index) {
            final friend = friends[index];
            return Card(
              child: ListTile(
                title: Text(friend.username),
                subtitle: Text(friend.doNotDisturb ? 'DND' : (friend.online ? 'Online' : 'Offline')),
                leading: CircleAvatar(backgroundColor: friend.online ? AppColors.online : Colors.grey),
                trailing: Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: friend.availableToTalk
                          ? () {
                              ref.read(voiceControllerProvider.notifier).ping(friend.id);
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ping sent')));
                            }
                          : null,
                      child: const Text('Ping'),
                    ),
                    ElevatedButton(
                      onPressed: friend.availableToTalk ? () => context.go('/voice/${friend.id}') : null,
                      child: const Text('Talk'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        error: (e, _) => Center(child: Text('Error: $e')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
