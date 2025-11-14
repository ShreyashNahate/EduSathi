import '../models/subject.dart';
import '../models/note.dart';

class DummyData {
  static final List<Subject> subjects = [
    Subject(
      id: 'physics',
      name: 'Physics\n\nभौतिकशास्त्र',
      nameMr: 'भौतिकशास्त्र',
      nameHi: 'भौतिक विज्ञान',
      icon: '⚛️',
    ),
    Subject(
      id: 'chemistry',
      name: 'Chemistry\n\nरसायनशास्त्र',
      nameMr: 'रसायनशास्त्र',
      nameHi: 'रसायन विज्ञान',
      icon: '🧪',
    ),
    Subject(
      id: 'mathematics',
      name: 'Mathematics\n\nगणित',
      nameMr: 'गणित',
      nameHi: 'गणित',
      icon: '📐',
    ),
    Subject(
      id: 'biology',
      name: 'Biology\n\nजीवशास्त्र',
      nameMr: 'जीवशास्त्र',
      nameHi: 'जीवविज्ञान',
      icon: '🧬',
    ),
    Subject(
      id: 'english',
      name: 'English\n\nइंग्रजी',
      nameMr: 'इंग्रजी',
      nameHi: 'अंग्रेज़ी',
      icon: '📖',
    ),
    Subject(
      id: 'computer_science',
      name: 'Computer Sciencen\n\nसंगणक विज्ञान',
      nameMr: 'संगणक विज्ञान',
      nameHi: 'कंप्यूटर विज्ञान',
      icon: '💻',
    ),
  ];

  static final List<Note> physicsNotes = [
    Note(
      id: '1',
      title: 'Laws of Motion',
      description: 'Basic concepts of Newton\'s Laws  of Motion',
      subjectId: 'physics',
      language: 'en',
    ),
    Note(
      id: '2',
      title: 'Gravitation',
      description: 'Universal Law of Gravitation and its applications',
      subjectId: 'physics',
      language: 'en',
    ),
    Note(
      id: '3',
      title: 'Refraction of Light',
      description: 'Laws of refraction and optical phenomena',
      subjectId: 'physics',
      language: 'en',
    ),
    Note(
      id: '4',
      title: 'Electromagnetism',
      description: 'Magnetic effects of electric current',
      subjectId: 'physics',
      language: 'en',
    ),
  ];

  static final List<Note> chemistryNotes = [
    Note(
      id: '1',
      title: 'Chemical Bonding',
      description: 'Types of chemical bonds and molecular structure',
      subjectId: 'chemistry',
      language: 'en',
    ),
    Note(
      id: '2',
      title: 'Organic Chemistry',
      description: 'Basic principles and hydrocarbons',
      subjectId: 'chemistry',
      language: 'en',
    ),
  ];

  static final List<PYQ> physicsPYQs = [
    PYQ(
      id: '1',
      year: '2023',
      description: 'Physics Previous Year Question Paper 2023',
      subjectId: 'physics',
      language: 'en',
    ),
    PYQ(
      id: '2',
      year: '2022',
      description: 'Physics Previous Year Question Paper 2022',
      subjectId: 'physics',
      language: 'en',
    ),
    PYQ(
      id: '3',
      year: '2021',
      description: 'Physics Previous Year Question Paper 2021',
      subjectId: 'physics',
      language: 'en',
    ),
  ];

  static List<Note> getNotesBySubject(String subjectId) {
    switch (subjectId) {
      case 'physics':
        return physicsNotes;
      case 'chemistry':
        return chemistryNotes;
      default:
        return [];
    }
  }

  static List<PYQ> getPYQsBySubject(String subjectId) {
    switch (subjectId) {
      case 'physics':
        return physicsPYQs;
      default:
        return [];
    }
  }

  // Admin dummy data
  static List<Map<String, dynamic>> uploadedItems = [
    {
      'id': '1',
      'title': 'Laws of Motion Notes',
      'subject': 'physics',
      'type': 'note',
      'language': 'en',
    },
    {
      'id': '2',
      'title': '2023 Physics PYQ',
      'subject': 'physics',
      'type': 'pyq',
      'language': 'en',
    },
  ];
}
