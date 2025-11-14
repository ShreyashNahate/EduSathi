import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'package:edusathi/services/dummy_data.dart';
import 'upload_notes_screen.dart';
import 'upload_pyq_screen.dart';
import 'manage_uploads_screen.dart';

class AdminDashboard extends StatelessWidget {
  final Function(Locale) setLocale;

  const AdminDashboard({super.key, required this.setLocale});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${localizations.admin!} Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (language) {
              setLocale(Locale(language));
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<String>(
                value: 'en',
                child: Text(localizations.english!),
              ),
              PopupMenuItem<String>(
                value: 'mr',
                child: Text(localizations.marathi!),
              ),
              PopupMenuItem<String>(
                value: 'hi',
                child: Text(localizations.hindi!),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.admin_panel_settings,
              size: 60,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            Text(
              '${localizations.welcome!}, Admin!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 40),
            _buildAdminOption(
              context,
              localizations.uploadNotes!,
              Icons.note_add,
              Colors.green,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UploadNotesScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            _buildAdminOption(
              context,
              localizations.uploadPYQ!,
              Icons.assignment_add,
              Colors.orange,
              () {
                // Navigator.push(
                // context,
                // MaterialPageRoute(
                //   builder: (context) => UploadPYQScreen(),
                // ),
                // );
              },
            ),
            const SizedBox(height: 20),
            _buildAdminOption(
              context,
              localizations.manageUploads!,
              Icons.manage_search,
              Colors.purple,
              () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => ManageUploadsScreen(),
                //   ),
                // );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminOption(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: Icon(icon, size: 32, color: color),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
