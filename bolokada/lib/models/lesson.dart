/// Représente une leçon individuelle au sein d'une formation.
class Lesson {
  final String id;
  final String title;
  final Duration duration;
  final bool isFreePreview;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    this.isFreePreview = false,
  });

  /// Durée formatée façon "12 min" ou "1 h 05".
  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0) {
      return '$hours h ${minutes.toString().padLeft(2, '0')}';
    }
    return '$minutes min';
  }
}
