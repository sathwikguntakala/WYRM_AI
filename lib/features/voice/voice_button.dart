import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

import 'voice_provider.dart';
import 'voice_service.dart';

class VoiceButton extends ConsumerWidget {
  final TextEditingController controller;

  const VoiceButton({super.key, required this.controller});

  Future<void> _toggleListening(WidgetRef ref) async {
    final status = await Permission.microphone.request();

    if (!status.isGranted) {
      return;
    }

    final listening = ref.read(isListeningProvider);

    if (listening) {
      await VoiceService.stopListening();
      ref.read(isListeningProvider.notifier).state = false;
      return;
    }

    ref.read(isListeningProvider.notifier).state = true;

    await VoiceService.startListening(
      onResult: (text) {
        controller.text = text;
        controller.selection = TextSelection.fromPosition(
          TextPosition(offset: controller.text.length),
        );
      },
    );

    ref.read(isListeningProvider.notifier).state = false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listening = ref.watch(isListeningProvider);

    return Container(
      width: 48,
      height: 48,
      margin: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        color: listening ? Colors.red : const Color(0xff1B2435),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        onPressed: () => _toggleListening(ref),
        icon: Icon(
          listening ? Icons.mic : Icons.mic_none_rounded,
          color: Colors.white,
        ),
      ),
    );
  }
}
