import 'dart:io';

void main() {
  List<String> studentNames = [];
  List<List<double>> studentGrades = [];

  int? numberOfStudents;

  // Get number of students
  while (numberOfStudents == null) {
    print("Enter number of students:");
    numberOfStudents = int.tryParse(stdin.readLineSync()!);

    if (numberOfStudents == null || numberOfStudents <= 0) {
      print("Invalid input. Please enter a valid positive number.");
      numberOfStudents = null;
    }
  }

  // Enter students data
  for (int i = 0; i < numberOfStudents; i++) {
    print("\nStudent ${i + 1}");

    print("Enter student name:");
    String name = stdin.readLineSync()!;
    studentNames.add(name);

    int? numberOfSubjects;

    while (numberOfSubjects == null) {
      print("Enter number of subjects:");
      numberOfSubjects = int.tryParse(stdin.readLineSync()!);

      if (numberOfSubjects == null || numberOfSubjects <= 0) {
        print("Invalid input. Enter a valid positive number.");
        numberOfSubjects = null;
      }
    }

    List<double> grades = [];

    for (int j = 0; j < numberOfSubjects; j++) {
      double? grade;

      while (grade == null) {
        print("Enter grade for subject ${j + 1}:");
        grade = double.tryParse(stdin.readLineSync()!);

        if (grade == null || grade < 0 || grade > 100) {
          print("Invalid grade. Enter a number between 0 and 100.");
          grade = null;
        }
      }

      grades.add(grade);
    }

    studentGrades.add(grades);
  }

  // Infinite menu
  while (true) {
    print("\n===== MENU =====");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");
    print("Choose an option:");

    int? choice = int.tryParse(stdin.readLineSync()!);

    if (choice == 1) {
      print("\n--- All Results ---");

      for (int i = 0; i < studentNames.length; i++) {
        double total = 0;

        for (double grade in studentGrades[i]) {
          total += grade;
        }

        double average = total / studentGrades[i].length;

        String gradeText;

        if (average < 60) {
          gradeText = "ضعيف";
        } else if (average < 70) {
          gradeText = "مقبول";
        } else if (average < 85) {
          gradeText = "جيد جداً";
        } else {
          gradeText = "ممتاز";
        }

        print(
          "${studentNames[i].toUpperCase()} - Avg: ${average.toStringAsFixed(2)} - Grade: $gradeText",
        );
      }
    } else if (choice == 2) {
      print("Enter student name to search:");
      String searchName = stdin.readLineSync()!;

      int index = studentNames.indexWhere(
        (name) => name.toLowerCase() == searchName.toLowerCase(),
      );

      if (index == -1) {
        print("Student not found.");
      } else {
        double total = 0;

        for (double grade in studentGrades[index]) {
          total += grade;
        }

        double average = total / studentGrades[index].length;

        String gradeText;

        if (average < 60) {
          gradeText = "F";
        } else if (average < 70) {
          gradeText = "D";
        } else if (average < 85) {
          gradeText = "C";
        } else {
          gradeText = "A";
        }

        print("Average: ${average.round()} - Grade: $gradeText");
      }
    } else if (choice == 3) {
      print("Program terminated.");
      break;
    } else {
      print("Invalid option. Please choose 1, 2, or 3.");
    }
  }
}
