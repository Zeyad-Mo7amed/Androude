void main() {
  Map<String, Map<String, List<double>>> studentGrades = {};

  void addCourse({
    required String studentName,
    required String courseName,
    List<double> grade = const [0, 0, 0],
  }) {
    studentGrades.putIfAbsent(studentName, () => {});
    studentGrades[studentName]!.putIfAbsent(courseName, () => []);
    studentGrades[studentName]![courseName]!.addAll(grade);
  }

  double averageGrade(String studentName, String courseName) {
    var grades = studentGrades[studentName]?[courseName];
    if (grades == null || grades.isEmpty) return 0;
    double sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }

  addCourse(
    studentName: "Makaruos",
    courseName: "Flutter",
    grade: [85, 90, 95],
  );

  print("Student Grades: $studentGrades");
  print(
    "Average grade for Makaruos in Flutter: ${averageGrade("Makaruos", "Flutter")}",
  );
}
