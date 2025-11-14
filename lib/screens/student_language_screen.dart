import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'student_dashboard.dart';

class StudentLanguageScreen extends StatefulWidget {
  final Function(Locale) setLocale;

  const StudentLanguageScreen({super.key, required this.setLocale});

  @override
  State<StudentLanguageScreen> createState() => _StudentLanguageScreenState();
}

class _StudentLanguageScreenState extends State<StudentLanguageScreen> {
  String? _selectedLanguage;

  void _changeLanguage(String code) {
    setState(() {
      _selectedLanguage = code;
    });
    widget.setLocale(Locale(code)); // instantly update app language
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.selectLanguage ?? 'Select Language'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.language, size: 60, color: Colors.blue),
            const SizedBox(height: 20),
            Text(
              localizations.selectLanguage ?? 'Select Language',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 40),

            // Language options
            _buildLanguageOption(localizations.english ?? 'English', 'en'),
            const SizedBox(height: 16),
            _buildLanguageOption(localizations.marathi ?? 'मराठी', 'mr'),
            const SizedBox(height: 16),
            _buildLanguageOption(localizations.hindi ?? 'हिंदी', 'hi'),

            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _selectedLanguage == null
                    ? null
                    : () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                StudentDashboard(setLocale: widget.setLocale),
                          ),
                          (route) => false,
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  localizations.welcome ?? 'Welcome',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String name, String code) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: const Icon(Icons.flag, color: Colors.blue),
        title: Text(
          name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: Radio<String>(
          value: code,
          groupValue: _selectedLanguage,
          onChanged: (value) => _changeLanguage(code),
        ),
        onTap: () => _changeLanguage(code),
      ),
    );
  }
}
