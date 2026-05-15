void main() {
  Set<String> nameStudent = {};

  void addStudent({required String name}) {
    nameStudent.add(name);
  }

  addStudent(name: "makaruos");
  addStudent(name: "makaruos");
  addStudent(name: "emad");
  addStudent(name: "awad");
  void printStudents() {
    print("Students : ");
    nameStudent.forEach((student) {
      print(student);
    });
  }

  printStudents();
}
