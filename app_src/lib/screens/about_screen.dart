import 'package:flutter/material.dart';
import '../theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/icon/icon.png', width: 120, height: 120),
            const SizedBox(height: 16),
            const Text('Bomoko Layer',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Votre partenaire tech, partout avec vous !',
                style: TextStyle(color: BomokoColors.yellow)),
            const SizedBox(height: 20),
            const Text('Bomoko Solution',
                style: TextStyle(color: Colors.white70)),
            const Text('bomokosolution@gmail.com',
                style: TextStyle(color: Colors.white70)),
            const Text('WhatsApp +243 89 198 90 36',
                style: TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
