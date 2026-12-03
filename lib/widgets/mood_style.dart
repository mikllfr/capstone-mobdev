import 'package:material_ui/material_ui.dart';
import '../models/mood_entry.dart';


class MoodStyle {
  static Color colorFor(MoodType mood) {
    switch (mood) {
      case MoodType.senang:
        return const Color(0xFFFFCA28);
      case MoodType.sedih:
        return const Color(0xFF42A5F5);
      case MoodType.marah:
        return const Color(0xFFEF5350);
      case MoodType.tenang:
        return const Color(0xFF26C6DA);
      case MoodType.cemas:
        return const Color(0xFF9575CD);
      case MoodType.bersemangat:
        return const Color(0xFFF06292);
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