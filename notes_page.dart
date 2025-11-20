import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Model data sederhana (tanpa id — sesuai soal: in-memory only)
class Note {
  final String title;
  final String description;
  Note(this.title, this.description);
}

class NotesPage extends StatefulWidget {
  final VoidCallback onLogout;
  final VoidCallback onToggleTheme;

  const NotesPage({
    super.key,
    required this.onLogout,
    required this.onToggleTheme,
  });

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final List<Note> _notes = []; // ✅ List in-memory (sesuai soal assessment)
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadLastNote(); // Opsional: muat catatan terakhir dari SharedPreferences
  }

  Future<void> _loadLastNote() async {
    final prefs = await SharedPreferences.getInstance();
    final lastTitle = prefs.getString('last_title');
    final lastDesc = prefs.getString('last_desc');
    if (lastTitle != null) {
      setState(() {
        _notes.insert(0, Note(lastTitle, lastDesc ?? ''));
      });
    }
  }

  Future<void> _saveLastNote(String title, String desc) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_title', title);
    await prefs.setString('last_desc', desc);
  }

  void _addNote() {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) return;

    final note = Note(title, _descCtrl.text.trim());
    setState(() {
      _notes.insert(0, note);
    });

    // Simpan ke SharedPreferences (opsional)
    _saveLastNote(title, note.description);

    // Snackbar sukses
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('✅ Catatan berhasil ditambahkan!'),
        backgroundColor: Colors.teal.shade700,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    _titleCtrl.clear();
    _descCtrl.clear();
    Navigator.pop(context);
  }

  void _deleteNote(int index) {
    final deletedNote = _notes[index];
    setState(() {
      _notes.removeAt(index);
    });

    // Snackbar hapus + undo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('“${deletedNote.title}” dihapus'),
        backgroundColor: Colors.red.shade600,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.white,
          onPressed: () {
            setState(() {
              _notes.insert(index, deletedNote);
            });
          },
        ),
      ),
    );
  }

  void _showAddDialog() {
    _titleCtrl.clear();
    _descCtrl.clear();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          '📝 Tambah Catatan',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 19,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.tealAccent.shade200
                : Colors.teal.shade800,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: InputDecoration(
                labelText: 'Judul',
                labelStyle: GoogleFonts.poppins(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.tealAccent.shade200
                      : Colors.teal.shade700,
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Deskripsi (opsional)',
                labelStyle: GoogleFonts.poppins(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white70
                      : Colors.teal.shade600,
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: Navigator.of(ctx).pop,
            child: Text(
              'Batal',
              style: GoogleFonts.poppins(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade400
                    : Colors.grey.shade700,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _addNote,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              'Simpan',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '🌿 Simple Notes',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.tealAccent.shade200 : Colors.teal.shade900,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(30),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '${_notes.length} catatan',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: isDark ? Colors.tealAccent.shade200 : Colors.teal.shade700,
              ),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.sunny : Icons.nightlight_round),
            onPressed: widget.onToggleTheme, // ✅ Aman: callback dari MyApp
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: widget.onLogout,
          ),
        ],
      ),
      body: _notes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.teal.shade900 : Colors.teal.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.edit_note_outlined,
                      size: 60,
                      color: isDark ? Colors.tealAccent.shade200 : Colors.teal.shade600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Belum ada catatan',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white70 : Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Tekan tombol + untuk menambah ide, tugas, atau hal penting lainnya.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: isDark ? Colors.white54 : Colors.grey.shade600,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return Dismissible(
                  key: Key('${note.title}-$index'),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red.shade100.withOpacity(isDark ? 0.3 : 1),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.red),
                  ),
                  onDismissed: (_) => _deleteNote(index),
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    elevation: 2,
                    color: isDark ? Colors.grey.shade800 : Colors.teal.shade50.withOpacity(0.7),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      title: Text(
                        note.title,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.tealAccent.shade200 : Colors.teal.shade900,
                        ),
                      ),
                      subtitle: note.description.isNotEmpty
                          ? Text(
                              note.description,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: isDark ? Colors.white70 : Colors.grey.shade700,
                              ),
                            )
                          : null,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        color: isDark ? Colors.tealAccent.shade200 : Colors.teal,
                        onPressed: () => _deleteNote(index),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
    );
  }
}