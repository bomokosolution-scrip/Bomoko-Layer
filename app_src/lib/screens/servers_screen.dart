import 'package:flutter/material.dart';
import '../models/vpn_config.dart';
import '../theme.dart';

class ServersScreen extends StatefulWidget {
  const ServersScreen({super.key});
  @override
  State<ServersScreen> createState() => _ServersScreenState();
}

class _ServersScreenState extends State<ServersScreen> {
  List<VpnConfig> configs = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await ConfigStore.all();
    setState(() => configs = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes configurations')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: BomokoColors.yellow,
        child: const Icon(Icons.add, color: BomokoColors.blueDark),
        onPressed: () =>
            Navigator.pushNamed(context, '/config').then((_) => _load()),
      ),
      body: configs.isEmpty
          ? const Center(child: Text('Aucune configuration. Ajoutez-en une.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: configs.length,
              itemBuilder: (context, i) {
                final c = configs[i];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  child: ListTile(
                    leading: const Icon(Icons.dns, color: BomokoColors.blue),
                    title: Text(c.remarks,
                        style: const TextStyle(color: Colors.black87)),
                    subtitle: Text('${c.address}:${c.port}',
                        style: const TextStyle(color: Colors.black45)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () async {
                        await ConfigStore.remove(i);
                        _load();
                      },
                    ),
                    onTap: () => Navigator.pop(context, c),
                  ),
                );
              },
            ),
    );
  }
}
