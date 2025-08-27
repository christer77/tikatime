import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'dart:async';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
  );

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  void _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Impossible d\'ouvrir l\'URL: $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('À Propos'),
      ),
      body: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.timer,
              size: 80,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Text(
              _packageInfo.appName.isNotEmpty ? _packageInfo.appName : 'Compte à Rebours',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Version ${_packageInfo.version} (Build ${_packageInfo.buildNumber})',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),           
            const SizedBox(height: 32),
            const Text(
              'Cette application vous permet de créer et de suivre des comptes à rebours pour vos événements importants.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text(
              'Fonctionnalités:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: Icon(Icons.add_circle_outline),
                  title: Text('Création d\'événements personnalisés'),
                ),
                ListTile(
                  leading: Icon(Icons.palette_outlined),
                  title: Text('Choix de la couleur pour chaque événement'),
                ),
                ListTile(
                  leading: Icon(Icons.notifications_none),
                  title: Text('Compte à rebours en temps réel'),
                ),
                ListTile(
                  leading: Icon(Icons.save_outlined),
                  title: Text('Sauvegarde des événements'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Développé avec ❤️ par christer77',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            const Text(
              'contact: kahashachrister77@gmail.com',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () => _launchURL('https://github.com/christer77/tikatime'),
                  tooltip: 'Voir le code source',
                ),
                IconButton(
                  icon: const Icon(Icons.email),
                  onPressed: () => _launchURL('mailto:kahashachrister77@gmail.com'),
                  tooltip: 'Nous contacter',
                ),
                
              ],
            ),
          ],
        ),
      ),
      )
    );
  }
}