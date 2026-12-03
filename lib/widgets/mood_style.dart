import 'package:material_ui/material_ui.dart';
import '../models/mood_entry.dart';


class MoodStyle {
  static Color colorFor(MoodType mood) {
    switch (mood) {
      case MoodType.senang:
        return const Color(0xFFFFC247);
      case MoodType.sedih:
        return const Color(0xFF5B9BF0);
      case MoodType.marah:
        return const Color(0xFFFF6B5B);
      case MoodType.tenang:
        return const Color(0xFF4ECDC4);
      case MoodType.cemas:
        return const Color(0xFFB49AF2);
      case MoodType.bersemangat:
        return const Color(0xFFFF7EB6);
    }
  }

    static String iconFor(MoodType mood) {
    switch (mood) {
      case MoodType.senang:
        return 'assets/icons/happy.svg';
      case MoodType.sedih:
        return 'assets/icons/sad.svg';
      case MoodType.marah:
        return 'assets/icons/angry.svg';
      case MoodType.tenang:
        return 'assets/icons/calm.svg';
      case MoodType.cemas:
        return 'assets/icons/anxious.svg';
      case MoodType.bersemangat:
        return 'assets/icons/excited.svg';
    }
  }
}