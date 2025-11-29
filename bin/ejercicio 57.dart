import 'dart:io';

void main() {
  stdout.write("Número positivo: ");
  double n = double.parse(stdin.readLineSync()!);

  double x = 0.1;
  double rn = (x + n / x) / 2;

  while ((rn - x).abs() >= 0.000001) {
    x = rn;
    rn = (x + n / x) / 2;
  }

  print("Raíz aproximada: $rn");
}
