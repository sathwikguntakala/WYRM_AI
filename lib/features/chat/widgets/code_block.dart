import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';

class CodeBlock extends StatelessWidget {
  final String code;
  final String language;

  const CodeBlock({super.key, required this.code, required this.language});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),

      decoration: BoxDecoration(
        color: const Color(0xff020617),

        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

            decoration: const BoxDecoration(
              color: Color(0xff111827),

              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  language.isEmpty ? "code" : language,

                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),

                IconButton(
                  icon: const Icon(Icons.copy, size: 18, color: Colors.white70),

                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: code));

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Copied code"),

                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: HighlightView(
              code,

              language: language.isEmpty ? "dart" : language,

              theme: atomOneDarkTheme,

              padding: const EdgeInsets.all(14),

              textStyle: const TextStyle(fontFamily: "monospace", fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
