import 'lesson.dart';

/// Représente une formation mise en vente sur Bolokada.
class Course {
  final String id;
  final String title;
  final String instructor;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int reviewsCount;
  final int studentsCount;
  final String imageUrl;
  final List<Lesson> lessons;
  final String level;

  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.studentsCount,
    required this.imageUrl,
    required this.lessons,
    this.level = 'Tous niveaux',
  });

  /// Prix formaté en francs CFA (XOF).
  String get formattedPrice {
    if (price == 0) return 'Gratuit';
    final asInt = price.toStringAsFixed(0);
    // Ajoute un séparateur de milliers simple.
    final buffer = StringBuffer();
    for (int i = 0; i < asInt.length; i++) {
      if (i > 0 && (asInt.length - i) % 3 == 0) buffer.write(' ');
      buffer.write(asInt[i]);
    }
    return '${buffer.toString()} FCFA';
  }

  /// Durée totale de la formation, calculée à partir des leçons.
  Duration get totalDuration =>
      lessons.fold(Duration.zero, (sum, l) => sum + l.duration);

  String get formattedTotalDuration {
    final hours = totalDuration.inHours;
    final minutes = totalDuration.inMinutes.remainder(60);
    if (hours > 0) return '$hours h $minutes min';
    return '$minutes min';
  }

  int get lessonsCount => lessons.length;
}
