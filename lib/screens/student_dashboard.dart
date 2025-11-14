import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'package:edusathi/services/dummy_data.dart';
import 'package:edusathi/models/subject.dart';
import 'subject_content_screen.dart';
import 'favorites_screen.dart';
import 'about_screen.dart';

class StudentDashboard extends StatefulWidget {
  final Function(Locale) setLocale;

  const StudentDashboard({super.key, required this.setLocale});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _currentIndex = 0;
  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      HomeScreen(setLocale: widget.setLocale),
      FavoritesScreen(),
      AboutScreen(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.appTitle!),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (language) {
              widget.setLocale(Locale(language));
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
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: localizations.home!,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite),
            label: localizations.favorites!,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.info),
            label: localizations.about!,
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final Function(Locale) setLocale;

  const HomeScreen({super.key, required this.setLocale});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${localizations.welcome!}!',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            localizations.selectRole!,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              itemCount: DummyData.subjects.length,
              itemBuilder: (context, index) {
                final subject = DummyData.subjects[index];
                return _buildSubjectCard(context, subject, languageCode);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(
      BuildContext context, Subject subject, String languageCode) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SubjectContentScreen(subject: subject),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              subject.icon,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 8),
            Text(
              subject.getLocalizedName(languageCode),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
