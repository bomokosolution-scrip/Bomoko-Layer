import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: BomokoColors.bg,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Image.asset('assets/icon/icon.png', width: 56, height: 56),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Bomoko Layer',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white12),
            _item(context, Icons.vpn_key, 'Configurations', '/config'),
            _item(context, Icons.block, 'Exclure des apps', '/exclude'),
            _item(context, Icons.groups, "Groupe d'assistance", null,
                url: 'https://t.me/bomokosolution'),
            _item(context, Icons.campaign, 'Chaîne Telegram', null,
                url: 'https://t.me/bomokosolution'),
            _item(context, Icons.info_outline, 'À propos', '/about'),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Votre partenaire tech, partout avec vous !',
                  style: TextStyle(color: Colors.white38, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String label,
      String? route, {String? url}) {
    return ListTile(
      leading: Icon(icon, color: BomokoColors.yellow),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        if (route != null) Navigator.pushNamed(context, route);
        if (url != null) Share.share(url);
      },
    );
  }
}
