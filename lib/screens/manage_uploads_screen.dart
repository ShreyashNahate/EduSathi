import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'package:edusathi/services/dummy_data.dart';

class ManageUploadsScreen extends StatefulWidget {
  const ManageUploadsScreen({super.key});

  @override
  State<ManageUploadsScreen> createState() => _ManageUploadsScreenState();
}

class _ManageUploadsScreenState extends State<ManageUploadsScreen> {
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.manageUploads!),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: DummyData.uploadedItems.isEmpty
          ? Center(
              child: Text(
                'No uploads yet',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: DummyData.uploadedItems.length,
              itemBuilder: (context, index) {
                final item = DummyData.uploadedItems[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                      item['type'] == 'note' ? Icons.note : Icons.assignment,
                      color:
                          item['type'] == 'note' ? Colors.green : Colors.orange,
                    ),
                    title: Text(item['title']),
                    subtitle: Text(
                        '${item['type']?.toUpperCase()} - ${item['subject']} - ${item['language']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Edit ${item['title']}'),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              DummyData.uploadedItems.removeAt(index);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Deleted ${item['title']}'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
