import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'package:edusathi/models/subject.dart';
import 'package:edusathi/services/dummy_data.dart';
import 'pdf_viewer_screen.dart';

class NotesScreen extends StatefulWidget {
  final Subject subject;

  const NotesScreen({super.key, required this.subject});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<dynamic> _filteredNotes = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredNotes = DummyData.getNotesBySubject(widget.subject.id);
  }

  void _filterNotes(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredNotes = DummyData.getNotesBySubject(widget.subject.id);
      } else {
        _filteredNotes =
            DummyData.getNotesBySubject(widget.subject.id).where((note) {
          return note.title.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            '${widget.subject.getLocalizedName(languageCode)} - ${localizations.notes!}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterNotes,
              decoration: InputDecoration(
                hintText: localizations.search!,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: _filteredNotes.isEmpty
                ? Center(
                    child: Text(
                      'No notes available',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredNotes.length,
                    itemBuilder: (context, index) {
                      final note = _filteredNotes[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: const Icon(Icons.note, color: Colors.green),
                          title: Text(
                            note.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(note.description),
                          trailing: IconButton(
                            icon: const Icon(Icons.favorite_border),
                            onPressed: () {
                              // Add to favorites functionality
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('Added to favorites: ${note.title}'),
                                ),
                              );
                            },
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PDFViewerScreen(
                                  title: 'Physics Chapter 1',
                                  pdfUrl:
                                      'https://drive.google.com/file/d/1POTQ-mArgSspWpVWpPVb5tFuPSRXoSlt/view?usp=drivesdk',
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
