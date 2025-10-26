import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.loraTextTheme()),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF558C89),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 55,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(height: 18),

            Text(
              'Lucy Hazel',
              style: GoogleFonts.lora(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),

            Text(
              'Flutter Developer',
              style: GoogleFonts.lora(fontSize: 18, color: Colors.white70),
            ),

            const SizedBox(height: 8),

            Container(
              width: 100,
              height: 1,
              color: Colors.white70,
              margin: const EdgeInsets.only(top: 5, bottom: 25),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  _buildContactCard(
                    icon: Icons.phone,
                    text: '+94 908 234 5678',
                  ),
                  const SizedBox(height: 15),
                  _buildContactCard(icon: Icons.email, text: 'lucy@gmail.com'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Custom Widget for contact card
  Widget _buildContactCard({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF558C89)),
          const SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.lora(
              fontSize: 16,
              color: const Color(0xFF355C56),
            ),
          ),
        ],
      ),
    );
  }
}
