import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'student_language_screen.dart';
import 'admin_login_screen.dart';

class RoleSelectionScreen extends StatefulWidget {
  final Function(Locale) setLocale;

  const RoleSelectionScreen({super.key, required this.setLocale});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  int _logoTapCount = 0;

  void _handleLogoTap() {
    _logoTapCount++;
    if (_logoTapCount == 3) {
      _logoTapCount = 0; // reset count
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AdminLoginScreen(setLocale: widget.setLocale),
        ),
      );
    }
    // Optional: reset tap count after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      _logoTapCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue, Colors.lightBlueAccent],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _handleLogoTap,
                  child: const Icon(
                    Icons.school,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'EduSathi',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                ),
                const SizedBox(height: 10),
                Text(
                  localizations.selectRole!,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 60),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StudentLanguageScreen(
                              setLocale: widget.setLocale),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 10,
                      shadowColor: Colors.blueAccent.withOpacity(0.4),
                    ),
                    child: Text(
                      "Get Started",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Tap logo 3 times for admin login",
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
