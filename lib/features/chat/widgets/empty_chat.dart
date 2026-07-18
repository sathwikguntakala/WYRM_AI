import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EmptyChat extends StatelessWidget {
  const EmptyChat({super.key});

  Widget suggestion(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      color: const Color(0xff182235),
      elevation: 0,
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurpleAccent),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white38,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 95,
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [Color(0xff8B5CF6), Color(0xff6366F1)],
                ),
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 48,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Welcome to WYRM AI",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Ask anything. Analyze PDFs.\nUnderstand Images.\nWrite Code.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                height: 1.6,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 40),

            suggestion(
              context,
              Icons.code,
              "Write Flutter Code",
              "Generate complete Flutter apps",
              () {},
            ),

            suggestion(
              context,
              Icons.picture_as_pdf,
              "Analyze PDF",
              "Chat with your documents",
              () {
                context.go("/");
              },
            ),

            suggestion(
              context,
              Icons.image,
              "Analyze Images",
              "Understand any picture",
              () {},
            ),

            suggestion(
              context,
              Icons.lightbulb,
              "Explain Anything",
              "Learn any topic in seconds",
              () {},
            ),
          ],
        ),
      ),
    );
  }
}
