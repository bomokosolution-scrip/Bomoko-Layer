import 'package:flutter/material.dart';
import '../models/vpn_config.dart';
import '../theme.dart';

class ConfigScreen extends StatefulWidget {
  const ConfigScreen({super.key});
  @override
  State<ConfigScreen> createState() => _ConfigScreenState();
}

class _ConfigScreenState extends State<ConfigScreen> {
  final remarks = TextEditingController(text: 'Mon serveur');
  final address = TextEditingController();
  final port = TextEditingController(text: '443');
  final uuid = TextEditingController();
  final path = TextEditingController(text: '/');
  final payloadHost = TextEditingController();
  String network = 'ws';
  bool tls = true;

  Future<void> _save() async {
    final c = VpnConfig(
      remarks: remarks.text,
      address: address.text,
      port: int.tryParse(port.text) ?? 443,
      uuid: uuid.text,
      network: network,
      path: path.text,
      payloadHost: payloadHost.text,
      tls: tls,
    );
    await ConfigStore.add(c);
    if (mounted) Navigator.pop(context);
  }

  InputDecoration _dec(String label) => InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        labelStyle: const TextStyle(color: Colors.black54),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle configuration')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
              controller: remarks,
              style: const TextStyle(color: Colors.black),
              decoration: _dec('Nom de la configuration')),
          const SizedBox(height: 14),
          TextField(
              controller: address,
              style: const TextStyle(color: Colors.black),
              decoration: _dec('Adresse / IP du serveur')),
          const SizedBox(height: 14),
          TextField(
              controller: port,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.black),
              decoration: _dec('Port')),
          const SizedBox(height: 14),
          TextField(
              controller: uuid,
              style: const TextStyle(color: Colors.black),
              decoration: _dec('UUID / Clé')),
          const SizedBox(height: 14),
          TextField(
              controller: path,
              style: const TextStyle(color: Colors.black),
              decoration: _dec('Chemin (path) websocket')),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: BomokoColors.blueDark, borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.cloud_sync, color: BomokoColors.yellow),
                    SizedBox(width: 8),
                    Text('Payload HTTP (en-tête Host)',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: payloadHost,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.black),
                  decoration: _dec('ex: monserveur.exemple.com'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SwitchListTile(
            value: tls,
            onChanged: (v) => setState(() => tls = v),
            title: const Text('TLS activé'),
            activeColor: BomokoColors.yellow,
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _save, child: const Text('ENREGISTRER LA CONFIG')),
        ],
      ),
    );
  }
}
