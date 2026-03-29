import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tenten/core/constants/app_colors.dart';
import 'package:tenten/features/voice/presentation/voice_controller.dart';

class VoiceScreen extends ConsumerWidget {
  const VoiceScreen({required this.friendId, super.key});

  final String friendId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(voiceControllerProvider);
    final controller = ref.read(voiceControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Voice')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Status: ${state.status}'),
            const SizedBox(height: 20),
            GestureDetector(
              onLongPressStart: (_) => controller.startHoldToTalk(friendId),
              onLongPressEnd: (_) => controller.stopHoldToTalk(),
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.red),
                child: const Center(
                  child: Text('HOLD TO TALK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Audio starts only when receiver accepts / or active talk is pressed.'),
          ],
        ),
      ),
    );
  }
}
