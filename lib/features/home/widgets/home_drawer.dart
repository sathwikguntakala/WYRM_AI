import 'package:flutter/material.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xff111827),

      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 25),

            const CircleAvatar(
              radius: 42,
              backgroundColor: Colors.deepPurple,
              child: Text(
                "S",
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Sathwik",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Powered by Gemini AI",
              style: TextStyle(color: Colors.white54),
            ),

            const SizedBox(height: 35),

            ListTile(
              leading: const Icon(Icons.add, color: Colors.white),
              title: const Text(
                "New Chat",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.history, color: Colors.white),
              title: const Text(
                "History",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.bookmark, color: Colors.white),
              title: const Text("Saved", style: TextStyle(color: Colors.white)),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.star, color: Colors.white),
              title: const Text(
                "Favorites",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            const Spacer(),

            const Divider(color: Colors.white24),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white),
              title: const Text(
                "Settings",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text(
                "About WYRM AI",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
