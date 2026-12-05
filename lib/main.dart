
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

void main() {
  runApp(const RadioModderApp());
}

class RadioModderApp extends StatelessWidget {
  const RadioModderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GTA RADIO MODDER',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1120),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF38BDF8),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const RadioHome(),
    );
  }
}

class RadioHome extends StatefulWidget {
  const RadioHome({super.key});

  @override
  State<RadioHome> createState() => _RadioHomeState();
}

class _RadioHomeState extends State<RadioHome> {
  String? fileName;
  String? filePath;
  int? fileSize;
  bool loading = false;

  Future<void> selectRpf() async {
    try {
      setState(() => loading = true);

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['rpf'],
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        return;
      }

      final file = result.files.first;

      setState(() {
        fileName = file.name;
        filePath = file.path;
        fileSize = file.size;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم اختيار ملف RPF بنجاح'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  String formatSize(int? bytes) {
    if (bytes == null) return 'غير معروف';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  Widget actionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(
          icon,
          color: const Color(0xFF38BDF8),
          size: 34,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),
        centerTitle: true,
        title: const Text(
          'GTA RADIO MODDER',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 25),

            const Icon(
              Icons.graphic_eq,
              size: 90,
              color: Color(0xFF38BDF8),
            ),

            const SizedBox(height: 15),

            const Center(
              child: Text(
                'GTA V RADIO WORKSHOP',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Center(
              child: Text(
                'Customize your Los Santos radio',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 15,
                ),
              ),
            ),

            const SizedBox(height: 35),

            actionCard(
              icon: Icons.folder_open,
              title: 'Select RPF Archive',
              subtitle: 'Choose RADIO_02_POP.rpf',
              onTap: loading ? () {} : selectRpf,
            ),

            if (loading)
              const Center(
                child: CircularProgressIndicator(),
              ),

            if (fileName != null) ...[
              const SizedBox(height: 12),
              Card(
                color: const Color(0xFF172554),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'SELECTED ARCHIVE',
                        style: TextStyle(
                          color: Color(0xFF38BDF8),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('File: $fileName'),
                      const SizedBox(height: 8),
                      Text('Size: ${formatSize(fileSize)}'),
                      const SizedBox(height: 8),
                      SelectableText(
                        'Path: ${filePath ?? "غير متاح"}',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 8),

            actionCard(
              icon: Icons.library_music,
              title: 'AWC Audio Extractor',
              subtitle: 'Coming in next development stage',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ميزة استخراج AWC قيد التطوير'),
                  ),
                );
              },
            ),

            actionCard(
              icon: Icons.music_note,
              title: 'Import Music',
              subtitle: 'Coming in next development stage',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ميزة استيراد الموسيقى قيد التطوير'),
                  ),
                );
              },
            ),

            actionCard(
              icon: Icons.backup,
              title: 'Create Backup',
              subtitle: 'Coming in next development stage',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ميزة النسخ الاحتياطي قيد التطوير'),
                  ),
                );
              },
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                'GTA RADIO MODDER • Android',
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
