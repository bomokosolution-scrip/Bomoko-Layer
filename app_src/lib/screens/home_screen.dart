import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_v2ray/flutter_v2ray.dart';
import 'package:animate_do/animate_do.dart';
import '../models/vpn_config.dart';
import '../theme.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final FlutterV2ray v2ray;
  List<VpnConfig> configs = [];
  VpnConfig? selected;
  bool connected = false;
  String duration = '00:00:00';

  @override
  void initState() {
    super.initState();
    v2ray = FlutterV2ray(
      onStatusChanged: (status) {
        setState(() {
          connected = status.state == 'CONNECTED';
          duration = status.duration;
        });
      },
    );
    v2ray.initializeV2Ray();
    _load();
  }

  Future<void> _load() async {
    final list = await ConfigStore.all();
    setState(() {
      configs = list;
      selected = list.isNotEmpty ? list.first : null;
    });
  }

  Future<void> _toggle() async {
    if (selected == null) {
      Navigator.pushNamed(context, '/config').then((_) => _load());
      return;
    }
    if (connected) {
      await v2ray.stopV2Ray();
    } else {
      final granted = await v2ray.requestPermission();
      if (!granted) return;
      await v2ray.startV2Ray(
        remark: selected!.remarks,
        config: selected!.toV2RayJson(),
        blockedApps: null,
        bypassSubnets: null,
        proxyOnly: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Bomoko Layer',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              onTap: () => Navigator.pushNamed(context, '/servers').then((_) => _load()),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.public, color: BomokoColors.blue),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        selected?.remarks ?? 'Aucune configuration',
                        style: const TextStyle(
                            color: Colors.black87, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: Colors.black45),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: Center(
              child: FadeIn(
                duration: const Duration(milliseconds: 500),
                child: GestureDetector(
                  onTap: _toggle,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: (connected ? BomokoColors.green : BomokoColors.blue)
                              .withOpacity(0.5),
                          blurRadius: 40,
                          spreadRadius: 6,
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.power_settings_new,
                            size: 64,
                            color: connected ? BomokoColors.green : BomokoColors.blue),
                        const SizedBox(height: 8),
                        Text(
                          connected ? 'Connecté' : 'Déconnecté',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: connected ? BomokoColors.green : BomokoColors.blue),
                        ),
                        if (connected)
                          Text(duration, style: const TextStyle(color: Colors.black45)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
