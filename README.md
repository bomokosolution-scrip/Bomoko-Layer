# Bomoko Layer

App VPN Flutter — Bomoko Solution.
- Package: `com.bomoko.layer`
- Une seule méthode de configuration : payload HTTP (en-tête Host) sur VLESS/WebSocket (V2Ray/Xray)
- Pas de système de minutes/temps
- UI : drawer, bottom nav 4 onglets, bouton connect animé

## Démarrer
1. Créez un repo GitHub, poussez ce contenu.
2. Le workflow `.github/workflows/build.yml` se déclenche sur push vers `main`
   (ou manuellement via "Run workflow") : il scaffold Android, génère les icônes
   dans tous les mipmap, puis build l'APK (release, split par ABI) et crée une Release.
3. En local : `flutter create --platforms=android --org com.bomoko --project-name layer .`
   puis copiez `app_src/lib`, `app_src/assets`, `app_src/pubspec.yaml` à la racine,
   `flutter pub get`, `flutter pub run flutter_launcher_icons`, `flutter run`.

## Format de fichier `.blay`
JSON exporté/importé contenant : remarks, address, port, uuid, network, path,
payloadHost, tls (voir `lib/models/vpn_config.dart`).
