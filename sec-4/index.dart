import 'dart:io';

void main() {
  // ========================
  // Part 1: Manage Student Names
  // ========================
  Set<String> students = {};

  void addStudent(String name) {
    students.add(name);
  }

  void printStudentsRecursive(List<String> list, [int index = 0]) {
    if (index < list.length) {
      print(list[index]);
      printStudentsRecursive(list, index + 1);
    }
  }

  void printStudentsLambda() {
    students.forEach((student) => print(student));
  }

  print("enter the student name");
  while (true) {
    stdout.write(" enter the student name : ");
    String? input = stdin.readLineSync();
    if (input == null || input.toLowerCase() == 'done') break;
    addStudent(input);
  }

  print("\nFor students you have entered (using self-recall):");
  printStudentsRecursive(students.toList());

  print("\nThe students you entered (using Lambda forEach):");
  printStudentsLambda();

  // ========================
  // Part 2: Manage Student Courses
  // ========================
  Map<String, Map<String, double>> studentCourses = {};

  void addCourse(String studentName, String courseName, [double grade = 0]) {
    if (!studentCourses.containsKey(studentName)) {
      studentCourses[studentName] = {};
    }
    studentCourses[studentName]![courseName] = grade;
  }

  double averageGrade(String studentName) {
    if (!studentCourses.containsKey(studentName)) return 0;
    var grades = studentCourses[studentName]!.values.toList();
    if (grades.isEmpty) return 0;
    double total = grades.reduce((a, b) => a + b);
    return total / grades.length;
  }

  print("\n=== Add courses for each student ===");
  for (var student in students) {
    while (true) {
      stdout.write('Enter the course name of the student $student (or "done" to dont complete the process):');
      String? course = stdin.readLineSync();
      if (course == null || course.toLowerCase() == 'done') break;

      stdout.write("Enter the course score (leave it blank for 0):");
      String? gradeInput = stdin.readLineSync();
      double grade = 0;
      if (gradeInput != null && gradeInput.isNotEmpty) {
        grade = double.tryParse(gradeInput) ?? 0;
      }
      addCourse(student, course, grade);
    }
  }

  print("\n=== List of courses and grades for each student ===");
  studentCourses.forEach((student, courses) {
    print("$student: $courses");
  });

  print("\n=== Average score of each student ===");
  students.forEach((student) {
    print("$student: ${averageGrade(student).toStringAsFixed(2)}");
  });
}
