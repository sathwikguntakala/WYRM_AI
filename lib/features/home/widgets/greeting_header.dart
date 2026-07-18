import 'package:flutter/material.dart';

class GreetingHeader extends StatelessWidget {
  const GreetingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Hello 👋",
          style: TextStyle(color: Colors.white70, fontSize: 18),
        ),
        const SizedBox(height: 8),
        const Text(
          "Welcome to WYRM AI",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Your intelligent AI assistant for chat, images, coding, PDFs and more.",
          style: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 15,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
