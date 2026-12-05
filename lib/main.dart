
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
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B1120),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF38BDF8),
          surface: Color(0xFF1E293B),
        ),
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
  String? archiveName;
  String? archivePath;
  final List<PlatformFile> songs = [];
  String status = 'اختر أرشيف محطة الراديو للبدء';

  Future<void> selectArchive() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['rpf'],
    );

    if (result == null || result.files.isEmpty) return;

    setState(() {
      archiveName = result.files.first.name;
      archivePath = result.files.first.path;
      status = 'تم اختيار الأرشيف بنجاح';
    });
  }

  Future<void> importMusic() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: true,
    );

    if (result == null) return;

    setState(() {
      songs.addAll(result.files);
      status = 'تمت إضافة ${result.files.length} ملف صوتي';
    });
  }

  void clearSongs() {
    setState(() {
      songs.clear();
      status = 'تم مسح قائمة الأغاني';
    });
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
        contentPadding: const EdgeInsets.all(18),
        leading: Icon(icon, color: const Color(0xFF38BDF8), size: 34),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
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
        title: const Text(
          'GTA RADIO MODDER',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF0B1120),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SizedBox(height: 25),
          const Icon(
            Icons.graphic_eq,
            size: 85,
            color: Color(0xFF38BDF8),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'GTA V RADIO WORKSHOP',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Customize your Los Santos radio',
              style: TextStyle(color: Colors.white60),
            ),
          ),
          const SizedBox(height: 35),

          actionCard(
            icon: Icons.folder_open,
            title: 'Select RPF Archive',
            subtitle: archiveName ?? 'Choose a radio .rpf file',
            onTap: selectArchive,
          ),

          actionCard(
            icon: Icons.library_music,
            title: 'Import Music',
            subtitle: 'Add your own audio files',
            onTap: importMusic,
          ),

          Card(
            color: const Color(0xFF1E293B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Imported Music',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (songs.isEmpty)
                    const Text(
                      'No music imported yet',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ...songs.asMap().entries.map((entry) {
                    return ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.music_note,
                        color: Color(0xFF38BDF8),
                      ),
                      title: Text(
                        entry.value.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        '${(entry.value.size / 1024 / 1024).toStringAsFixed(2)} MB',
                      ),
                    );
                  }),
                  if (songs.isNotEmpty)
                    TextButton.icon(
                      onPressed: clearSongs,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Clear list'),
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              status,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF4ADEB0)),
            ),
          ),

          const SizedBox(height: 18),
          const Text(
            'RPF editing engine is not implemented yet. '
            'Your original game files are not modified.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
