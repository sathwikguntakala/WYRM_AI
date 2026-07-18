import 'package:flutter/material.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(radius: 14, child: Icon(Icons.smart_toy, size: 16)),
          SizedBox(width: 12),
          Text("WYRM AI is typing...", style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
