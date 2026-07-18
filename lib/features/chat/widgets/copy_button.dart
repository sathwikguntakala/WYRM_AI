import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CopyButton extends StatelessWidget {
  final String code;

  const CopyButton({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: "Copy",
      icon: const Icon(Icons.copy_rounded, color: Colors.white70, size: 18),
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: code));

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Code copied to clipboard"),
              duration: Duration(seconds: 1),
            ),
          );
        }
      },
    );
  }
}
