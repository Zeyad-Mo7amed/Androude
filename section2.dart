import 'dart:math';

void main() {
  int degree = Random().nextInt(100);

  print("Your degree = $degree");

  switch (degree) {
    case >= 95:
      print("Your grade = +A");
      break;
    case >= 90:
      print("Your grade = -A");
      break;
    case >= 85:
      print("Your grade = +B");
      break;
    case >= 80:
      print("Your grade = -B");
      break;
    case >= 75:
      print("Your grade = +C");
      break;
    case >= 70:
      print("Your grade = -C");
      break;
    case >= 65:
      print("Your grade = +D");
      break;
    case >= 60:
      print("Your grade = -D");
      break;
    default:
      print("Your grade = F");
  }
}
