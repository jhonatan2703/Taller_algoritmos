import 'dart:io';

void main() {
  stdout.write("Edad en años: ");
  double edad = double.parse(stdin.readLineSync()!);

  stdout.write("Sexo (M/F): ");
  String sexo = stdin.readLineSync()!.toUpperCase();

  stdout.write("Nivel de hemoglobina: ");
  double h = double.parse(stdin.readLineSync()!);

  double min = 0, max = 0;

  if (edad <= 1 / 12) {
    min = 13;
    max = 26;
  } else if (edad <= 0.5) {
    min = 10;
    max = 18;
  } else if (edad <= 1) {
    min = 11;
    max = 15;
  } else if (edad <= 5) {
    min = 11.5;
    max = 15;
  } else if (edad <= 10) {
    min = 12.6;
    max = 15.5;
  } else if (edad <= 15) {
    min = 13;
    max = 15.5;
  } else if (sexo == "F") {
    min = 12;
    max = 16;
  } else if (sexo == "M") {
    min = 14;
    max = 18;
  }

  if (h >= min && h <= max) {
    print("Negativo a anemia");
  } else {
    print("Positivo a anemia");
  }
}
