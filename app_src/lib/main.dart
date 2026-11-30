import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/home_screen.dart';
import 'screens/config_screen.dart';
import 'screens/servers_screen.dart';
import 'screens/about_screen.dart';
import 'widgets/bottom_nav.dart';

void main() => runApp(const BomokoLayerApp());

class BomokoLayerApp extends StatelessWidget {
  const BomokoLayerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bomoko Layer',
      debugShowCheckedModeBanner: false,
      theme: bomokoTheme(),
      home: const RootNav(),
      routes: {
        '/config': (_) => const ConfigScreen(),
        '/servers': (_) => const ServersScreen(),
        '/about': (_) => const AboutScreen(),
      },
    );
  }
}

/// Coquille avec bottom nav (Accueil / Serveurs / Config / Infos)
class RootNav extends StatefulWidget {
  const RootNav({super.key});
  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {
  int index = 0;
  final pages = const [
    HomeScreen(),
    ServersScreen(),
    ConfigScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar:
          BomokoBottomNav(index: index, onTap: (i) => setState(() => index = i)),
    );
  }
}
