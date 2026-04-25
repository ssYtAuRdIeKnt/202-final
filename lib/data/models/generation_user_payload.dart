import 'activity_level.dart';

final class GenerationUserPayload {
  const GenerationUserPayload({
    required this.name,
    required this.email,
    required this.password,
    required this.age,
    required this.weight,
    required this.height,
    required this.activityLevel,
    required this.benchPr,
    required this.squatPr,
    required this.deadliftPr,
  });

  final String name;
  final String email;
  final String password;
  final int age;
  final double weight;
  final double height;
  final ActivityLevel activityLevel;
  final double benchPr;
  final double squatPr;
  final double deadliftPr;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'password': password,
        'age': age,
        'weight': weight,
        'height': height,
        'activityLevel': activityLevel.wireName,
        'benchPr': benchPr,
        'squatPr': squatPr,
        'deadliftPr': deadliftPr,
      };
}
