import 'package:flutter/material.dart';
import 'package:edusathi/l10n/app_localizations.dart';
import 'package:edusathi/services/dummy_data.dart';

class UploadPYQScreen extends StatefulWidget {
  const UploadPYQScreen({super.key});

  @override
  State<UploadPYQScreen> createState() => _UploadPYQScreenState();
}

class _UploadPYQScreenState extends State<UploadPYQScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String? _selectedSubject;
  String? _selectedLanguage;

  void _submitForm(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      // Add to dummy data
      DummyData.uploadedItems.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': '${_yearController.text} PYQ',
        'subject': _selectedSubject,
        'type': 'pyq',
        'language': _selectedLanguage,
        'description': _descriptionController.text,
        'year': _yearController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('PYQ Uploaded Successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Clear form
      _yearController.clear();
      _descriptionController.clear();
      setState(() {
        _selectedSubject = null;
        _selectedLanguage = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.uploadPYQ!),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _yearController,
                decoration: InputDecoration(
                  labelText: 'Year',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter year';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedSubject,
                decoration: InputDecoration(
                  labelText: localizations.subject!,
                  border: OutlineInputBorder(),
                ),
                items: DummyData.subjects.map((subject) {
                  return DropdownMenuItem<String>(
                    value: subject.id,
                    child: Text(subject.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedSubject = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select subject';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedLanguage,
                decoration: InputDecoration(
                  labelText: localizations.language!,
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: 'en',
                    child: Text(localizations.english!),
                  ),
                  DropdownMenuItem(
                    value: 'mr',
                    child: Text(localizations.marathi!),
                  ),
                  DropdownMenuItem(
                    value: 'hi',
                    child: Text(localizations.hindi!),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select language';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: localizations.description!,
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => _submitForm(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: Text(
                    localizations.submit!,
                    style: TextStyle(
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
      ),
    );
  }
}
