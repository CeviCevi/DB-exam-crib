import 'package:tester/data/data_teor.dart';
import 'package:tester/data/dete_pr.dart';

Map<String, String> findMatchingQuestions(String partialQuestion) {
  partialQuestion = partialQuestion.toLowerCase().trim();

  Map<String, String> result = {};

  questionsMap.forEach((key, value) {
    if (key.toLowerCase().contains(partialQuestion)) {
      result[key] = value;
    }
  });

  return result;
}

Map<String, String> findMatchingTasks(String partialQuestion) {
  partialQuestion = partialQuestion.toLowerCase().trim();

  Map<String, String> result = {};

  sqlTasksMap.forEach((key, value) {
    if (key.toLowerCase().contains(partialQuestion)) {
      result[key] = value;
    }
  });

  return result;
}
