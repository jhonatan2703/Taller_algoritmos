import 'dart:io';
import 'dart:math';

void main() {
  stdout.write("A: ");
  double a = double.parse(stdin.readLineSync()!);

  stdout.write("B: ");
  double b = double.parse(stdin.readLineSync()!);

  stdout.write("C: ");
  double c = double.parse(stdin.readLineSync()!);

  double d = b * b - 4 * a * c;

  if (d == 0) {
    double x = -b / (2 * a);
    print("X1 = X2 = $x");
  } else if (d > 0) {
    double x1 = (-b + sqrt(d)) / (2 * a);
    double x2 = (-b - sqrt(d)) / (2 * a);
    print("X1 = $x1");
    print("X2 = $x2");
  } else {
    print("Soluciones complejas");
  }
}
