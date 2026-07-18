import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/github.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class MarkdownMessage extends StatelessWidget {
  final String text;

  const MarkdownMessage({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      selectable: true,
      data: text,
      styleSheet: MarkdownStyleSheet(
        p: const TextStyle(color: Colors.white, fontSize: 16, height: 1.6),
        h1: const TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        h2: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        h3: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        code: const TextStyle(color: Colors.orange, fontFamily: 'monospace'),
        codeblockDecoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(12),
        ),
        blockquote: const TextStyle(color: Colors.white70),
        listBullet: const TextStyle(color: Colors.white),
      ),
      builders: {'code': CodeBuilder()},
    );
  }
}

class CodeBuilder extends MarkdownElementBuilder {
  @override
  Widget visitElementAfter(dynamic element, TextStyle? preferredStyle) {
    final code = element.textContent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            icon: const Icon(Icons.copy, color: Colors.white70, size: 18),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: code));
            },
          ),
        ),
        HighlightView(
          code,
          language: 'dart',
          theme: githubTheme,
          padding: const EdgeInsets.all(16),
          textStyle: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 14,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
