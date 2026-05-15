class Person {
  String name;
  int _age;
  static String universityName = "Sohag University";

  Person(this.name, this._age);

  int get age => _age;
  set age(int value) {
    if (value > 0) {
      _age = value;
    }
  }
}

class Employee extends Person {
  double salary;
  Employee(String name, int age, this.salary) : super(name, age);

  void showInfo() {
    print("University: $Person.universityName");
    print("Name: $name");
    print("Age: $age");
    print("Salary: $salary");
  }
}

abstract class Skills {
  void programming();
  void communication();
}

class Developer extends Employee implements Skills {
  String programmingSkill;
  String communicationSkill;

  Developer({
    required String name,
    required int age,
    required double salary,
    required this.programmingSkill,
    required this.communicationSkill,
  }) : super(name, age, salary);

  @override
  void programming() {
    print("Programming skill: $programmingSkill");
  }

  @override
  void communication() {
    print("Communication skill: $communicationSkill");
  }
}

void main() {
  Developer dev = Developer(
    name: "Makaruos",
    age: 22,
    salary: 15000,
    programmingSkill: "Flutter developer",
    communicationSkill: "Good team communication",
  );

  dev.showInfo();
  dev.programming();
  dev.communication();
}
