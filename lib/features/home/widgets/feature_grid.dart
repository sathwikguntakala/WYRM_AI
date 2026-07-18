import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'feature_card.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      (
        title: "AI Chat",
        subtitle: "Talk with WYRM AI",
        icon: Icons.chat_rounded,
        color: Colors.blue,
        route: "/chat",
      ),
      (
        title: "Image AI",
        subtitle: "Analyze any image",
        icon: Icons.image_rounded,
        color: Colors.purple,
        route: "/image",
      ),
      (
        title: "PDF Assistant",
        subtitle: "Chat with PDF files",
        icon: Icons.picture_as_pdf_rounded,
        color: Colors.red,
        route: "/pdf",
      ),
      (
        title: "Code AI",
        subtitle: "Generate and explain code",
        icon: Icons.code_rounded,
        color: Colors.green,
        route: "/code",
      ),
      (
        title: "Voice AI",
        subtitle: "Talk using your voice",
        icon: Icons.mic_rounded,
        color: Colors.orange,
        route: "/voice",
      ),
      (
        title: "Translator",
        subtitle: "Translate any language",
        icon: Icons.translate_rounded,
        color: Colors.teal,
        route: "/translator",
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: features.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final feature = features[index];

        return FeatureCard(
          title: feature.title,
          subtitle: feature.subtitle,
          icon: feature.icon,
          color: feature.color,
          onTap: () {
            context.push(feature.route);
          },
        );
      },
    );
  }
}
