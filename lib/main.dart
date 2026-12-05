
import 'package:flutter/material.dart';

void main() {
  runApp(const GTARadioApp());
}

class GTARadioApp extends StatelessWidget {
  const GTARadioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GTA Radio Modder',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B1120),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF38BDF8),
          surface: Color(0xFF1E293B),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget actionCard(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      color: const Color(0xFF1E293B),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: Icon(icon, color: const Color(0xFF38BDF8), size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
        title: const Text(
          'GTA RADIO MODDER',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.graphic_eq,
              color: Color(0xFF38BDF8),
              size: 75,
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'GTA V RADIO WORKSHOP',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Customize your Los Santos radio',
                style: TextStyle(color: Colors.white54),
              ),
            ),
            const SizedBox(height: 30),
            actionCard(
              Icons.folder_open,
              'Select RPF Archive',
              'Choose RADIO_02_POP.rpf',
              () => _showMessage(context, 'RPF selection is next'),
            ),
            actionCard(
              Icons.library_music,
              'AWC Audio Extractor',
              'Inspect audio containers',
              () => _showMessage(context, 'AWC extractor is not implemented yet'),
            ),
            actionCard(
              Icons.music_note,
              'Import Music',
              'Choose your own music',
              () => _showMessage(context, 'Music import is next'),
            ),
            actionCard(
              Icons.backup,
              'Create Backup',
              'Protect original game files',
              () => _showMessage(context, 'Backup feature is next'),
            ),
            const SizedBox(height: 25),
            const Center(
              child: Text(
                'GTA Radio Modder • Android',
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
