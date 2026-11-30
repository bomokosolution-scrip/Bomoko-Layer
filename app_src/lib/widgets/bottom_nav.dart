import 'package:flutter/material.dart';

class BomokoBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const BomokoBottomNav({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 16,
              offset: const Offset(0, 6))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BottomNavigationBar(
          currentIndex: index,
          onTap: onTap,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Accueil'),
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Serveurs'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Config'),
            BottomNavigationBarItem(icon: Icon(Icons.info_rounded), label: 'Infos'),
          ],
        ),
      ),
    );
  }
}
