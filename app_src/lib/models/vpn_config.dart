import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Une configuration de tunnel Bomoko Layer.
/// Stockée/partagée sous forme de fichier .blay (JSON).
class VpnConfig {
  String remarks;
  String address; // host du serveur
  int port;
  String uuid; // id / clé du compte
  String network; // ws, tcp, grpc
  String path; // chemin websocket
  String payloadHost; // "Host" header envoyé (le fameux payload HTTP)
  bool tls;

  VpnConfig({
    required this.remarks,
    required this.address,
    required this.port,
    required this.uuid,
    this.network = 'ws',
    this.path = '/',
    this.payloadHost = '',
    this.tls = false,
  });

  Map<String, dynamic> toJson() => {
        'remarks': remarks,
        'address': address,
        'port': port,
        'uuid': uuid,
        'network': network,
        'path': path,
        'payloadHost': payloadHost,
        'tls': tls,
      };

  factory VpnConfig.fromJson(Map<String, dynamic> j) => VpnConfig(
        remarks: j['remarks'] ?? 'Bomoko Layer',
        address: j['address'] ?? '',
        port: j['port'] ?? 443,
        uuid: j['uuid'] ?? '',
        network: j['network'] ?? 'ws',
        path: j['path'] ?? '/',
        payloadHost: j['payloadHost'] ?? '',
        tls: j['tls'] ?? false,
      );

  String encode() => jsonEncode(toJson());
  factory VpnConfig.decode(String s) => VpnConfig.fromJson(jsonDecode(s));

  /// Génère la config V2Ray (VLESS/VMess over WS) au format JSON,
  /// en injectant le payloadHost comme en-tête HTTP "Host" (headers.Host)
  /// -> c'est ce champ qui joue le rôle du "Payload" dans les apps type LinkLayer.
  String toV2RayJson() {
    return jsonEncode({
      "remarks": remarks,
      "log": {"loglevel": "warning"},
      "inbounds": [
        {
          "tag": "socks",
          "port": 10808,
          "listen": "127.0.0.1",
          "protocol": "socks",
          "settings": {"udp": true}
        }
      ],
      "outbounds": [
        {
          "protocol": "vless",
          "settings": {
            "vnext": [
              {
                "address": address,
                "port": port,
                "users": [
                  {"id": uuid, "encryption": "none"}
                ]
              }
            ]
          },
          "streamSettings": {
            "network": network,
            "security": tls ? "tls" : "none",
            "wsSettings": {
              "path": path,
              "headers": {"Host": payloadHost.isEmpty ? address : payloadHost}
            }
          }
        }
      ]
    });
  }
}

class ConfigStore {
  static const _key = 'bomoko_configs';

  static Future<List<VpnConfig>> all() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((e) => VpnConfig.decode(e)).toList();
  }

  static Future<void> save(List<VpnConfig> configs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, configs.map((e) => e.encode()).toList());
  }

  static Future<void> add(VpnConfig c) async {
    final list = await all();
    list.add(c);
    await save(list);
  }

  static Future<void> remove(int index) async {
    final list = await all();
    list.removeAt(index);
    await save(list);
  }
}
