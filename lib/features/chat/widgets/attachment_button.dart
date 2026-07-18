import 'package:flutter/material.dart';

class AttachmentButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AttachmentButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: const Color(0xff1B2435),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        onPressed: onPressed,
        splashRadius: 20,
        icon: const Icon(Icons.add, color: Colors.white70, size: 20),
      ),
    );
  }
}
