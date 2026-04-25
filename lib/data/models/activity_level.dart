enum ActivityLevel { beginner, intermediate, advanced }

extension ActivityLevelJson on ActivityLevel {
  String get wireName => switch (this) {
        ActivityLevel.beginner => 'BEGINNER',
        ActivityLevel.intermediate => 'INTERMEDIATE',
        ActivityLevel.advanced => 'ADVANCED',
      };
}
