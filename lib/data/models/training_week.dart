final class TrainingWeek {
  const TrainingWeek({
    required this.weekNumber,
    required this.weekStructure,
  });

  final int weekNumber;
  final List<dynamic> weekStructure;

  factory TrainingWeek.fromJson(Map<String, dynamic> json) {
    return TrainingWeek(
      weekNumber: (json['weekNumber'] as num).toInt(),
      weekStructure: json['weekStructure'] as List<dynamic>? ?? const [],
    );
  }
}
