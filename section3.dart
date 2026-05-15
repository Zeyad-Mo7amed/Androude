import 'dart:io';

void main() {
  List<String> namesStudents = [];
  List<List<double>> grades = [];
  double allGrade;
  double average;
  List<double> averages = [];
  String letterGrade;
  print("Enter the number of students: ");
  int numberOfStudents = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < numberOfStudents; i++) {
    allGrade = 0;
    print("Enter the name of student ${i + 1}: ");
    String name = stdin.readLineSync()!;
    namesStudents.add(name.toUpperCase());

    print("Enter the number of subjects of $name: ");
    int numberOfSubjects = int.parse(stdin.readLineSync()!);

    print("Enter collect the grades of $name: ");
    for (int j = 0; j < numberOfSubjects; j++) {
      double grade = double.parse(stdin.readLineSync()!);
      if (grades.length <= i) {
        grades.add([]);
      }
      grades[i].add(grade);
      allGrade += grade;
    }
    average = allGrade / numberOfSubjects;
    averages.add(average);
  }

  while (true) {
    print("""
    Enter "1" --> Show All Students
    Enter "2" --> Search Student
    Enter "3" --> Exit
    """);

    String? input = stdin.readLineSync();
    if (input == "1") {
      print("Showing all students");
      for (int i = 0; i < numberOfStudents; i++) {
        if (averages[i] >= 90) {
          letterGrade = "A";
        } else if (averages[i] >= 80) {
          letterGrade = "B";
        } else if (averages[i] >= 70) {
          letterGrade = "C";
        } else if (averages[i] >= 60) {
          letterGrade = "D";
        } else {
          letterGrade = "F";
        }
        print(
          "Student ${i + 1}: Name: ${namesStudents[i]}, Collect the Grades: ${grades[i]}, Average: ${averages[i]}, Letter Grade: $letterGrade",
        );
      }
    } else if (input == "2") {
      print("Enter the name of the student to search: ");
      String searchName = stdin.readLineSync()!.toUpperCase();
      int index = namesStudents.indexOf(searchName);
      if (index != -1) {
        if (averages[index] >= 90) {
          letterGrade = "A";
        } else if (averages[index] >= 80) {
          letterGrade = "B";
        } else if (averages[index] >= 70) {
          letterGrade = "C";
        } else if (averages[index] >= 60) {
          letterGrade = "D";
        } else {
          letterGrade = "F";
        }
        print(
          "Student: Name: ${namesStudents[index]}, Collect the Grades: ${grades[index]}, Average: ${averages[index]}, Letter Grade: $letterGrade",
        );
      } else {
        print("Student not found.");
      }
    } else if (input == "3") {
      print("Exiting the program");
      break;
    } else {
      print("Invalid input. Please try again.");
    }
  }
}
