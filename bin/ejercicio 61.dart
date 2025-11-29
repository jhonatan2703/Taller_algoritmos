import 'dart:io';

void main() {
  stdout.write("Multiplicando: ");
  int a = int.parse(stdin.readLineSync()!);

  stdout.write("Multiplicador: ");
  int b = int.parse(stdin.readLineSync()!);

  int suma = 0;

  while (a >= 1) {
    if (a % 2 == 1) suma += b;
    a ~/= 2;
    b *= 2;
  }

  print("Resultado: $suma");
}
