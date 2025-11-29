import 'dart:io';

void main() {
  stdout.write("Capital: ");
  double capital = double.parse(stdin.readLineSync()!);

  stdout.write("Tasa anual (%): ");
  double tasa = double.parse(stdin.readLineSync()!);

  stdout.write("Semanas: ");
  int semanas = int.parse(stdin.readLineSync()!);

  int dias = semanas * 7;

  for (int i = 0; i < dias; i++) {
    double interesDia = (tasa / 100) * capital / 365;
    capital += interesDia;
  }

  print("Capital acumulado: ${capital.toStringAsFixed(2)}");
}
