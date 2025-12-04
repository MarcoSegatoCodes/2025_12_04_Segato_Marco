class Exercise {
  Exercise({
    required this.name,
    required this.score,
    required this.submittedAt,
  });
  String name;
  int score;
  DateTime submittedAt;

  bool get isPassed => score >= 60;
}

List<Exercise> passedOnly(List<Exercise> exercises) {
  List<Exercise> passedExercises = [];
  for (var exercise in exercises) {
    if (exercise.isPassed) {
      passedExercises.add(exercise);
    }
  }
  return passedExercises;
}

double averageScore(List<Exercise> exercises) {
  if (exercises.isEmpty) return 0.0;

  int totalScore = 0;
  for (var exercise in exercises) {
    totalScore += exercise.score;
  }
  return totalScore / exercises.length;
}

String bestStudent(List<Exercise> exercises) {
  if (exercises.isEmpty) return "Nessun esercizio";

  Exercise best = exercises[0];
  for (var exercise in exercises) {
    if (exercise.score > best.score) {
      best = exercise;
    }
  }
  return best.name;
}

void main() {
  List<Exercise> exercises = [
    Exercise(name: "Marco", score: 95, submittedAt: DateTime.now()),
    Exercise(name: "Luca", score: 55, submittedAt: DateTime.now()),
    Exercise(name: "Chiara", score: 20, submittedAt: DateTime.now()),
    Exercise(name: "Giacomo", score: 75, submittedAt: DateTime.now()),
  ];

  var passedExercises = passedOnly(exercises);
  print(passedExercises.length);

  double averageTotalScore = averageScore(exercises);
  print(averageTotalScore);

  String bestStudentOutOfAll = bestStudent(exercises);
  print(bestStudentOutOfAll);
}
