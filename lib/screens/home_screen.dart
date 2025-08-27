import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../models/event.dart';
import '../widgets/countdown_card.dart';
import 'add_event_screen.dart';
import 'about_screen.dart'; // Import ajouté

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Event> events = [];
  late SharedPreferences _prefs;
  String _appName = 'Chargement...';
  String _appVersion = '1.0.0';

  @override
  void initState() {
    super.initState();
    _initPrefs();
    _loadAppName();
  }

  void _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    _loadEvents();
  }

  void _loadEvents() {
    final eventsData = _prefs.getStringList('events') ?? [];
    setState(() {
      events = eventsData.map((e) => Event.fromMap(json.decode(e))).toList();
    });
  }

  Future<void> _loadAppName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appName = packageInfo.appName;
      _appVersion = packageInfo.version;
    });
  }

  void _saveEvents() {
    final eventsData = events.map((e) => json.encode(e.toMap())).toList();
    _prefs.setStringList('events', eventsData);
  }

  void _addEvent(Event event) {
    setState(() {
      events.add(event);
    });
    _saveEvents();
  }

  void _deleteEvent(String id) {
    setState(() {
      events.removeWhere((event) => event.id == id);
    });
    _saveEvents();
  }

  void _navigateToAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AboutScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(_appName),
        backgroundColor: Color.fromARGB(208, 243, 11, 3),
        foregroundColor: Colors.white,
        actions: [
          // Ajout du menu
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'about') {
                _navigateToAbout();
              }
            },
            itemBuilder: (BuildContext context) {
              return {'À Propos': 'about'}.entries.map((entry) {
                return PopupMenuItem<String>(
                  value: entry.value,
                  child: Text(entry.key),
                );
              }).toList();
            },
          ),
        ],
      ),
      body:
        events.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event, size: 64, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Aucun événement',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appuyez sur le bouton + pour en ajouter',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: events.length,
              itemBuilder: (context, index) {
                return CountdownCard(
                  event: events[index],
                  onDelete: () => _deleteEvent(events[index].id),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddEventScreen()),
          );
          if (result != null) {
            _addEvent(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}