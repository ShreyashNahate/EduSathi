import 'package:flutter/material.dart';
import 'package:edusathi/services/dummy_data.dart';
import 'package:edusathi/models/subject.dart';
import 'subject_content_screen.dart';

class StreamSubjectScreen extends StatelessWidget {
  final String streamName;

  const StreamSubjectScreen({super.key, required this.streamName});

  @override
  Widget build(BuildContext context) {
    final List<Subject> subjects = DummyData.getSubjectsByStream(streamName);

    return Scaffold(
      appBar: AppBar(
        title: Text("$streamName Subjects"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: subjects.isEmpty
            ? const Center(
                child: Text(
                  "No subjects found.",
                  style: TextStyle(fontSize: 18),
                ),
              )
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: subjects.length,
                itemBuilder: (context, index) {
                  final subject = subjects[index];
                  return _buildSubjectCard(context, subject);
                },
              ),
      ),
    );
  }

  Widget _buildSubjectCard(BuildContext context, Subject subject) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SubjectContentScreen(subject: subject),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(subject.icon, style: const TextStyle(fontSize: 34)),
            const SizedBox(height: 10),
            Text(
              subject.nameMr.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
