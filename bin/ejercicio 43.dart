import 'dart:io';

void main() {
  stdout.write("Capital actual: ");
  double capital = double.parse(stdin.readLineSync()!);

  double prestamo = 0;

  if (capital < 0) {
    prestamo = 10000 - capital;
    capital = 10000;
  } else if (capital <= 20000) {
    prestamo = 20000 - capital;
    capital = 20000;
  }

  double equipo = 5000;
  double mobiliario = 2000;
  double resto = capital - equipo - mobiliario;
  double insumos = resto / 2;
  double incentivos = resto / 2;

  print("Préstamo solicitado: $prestamo");
  print("Insumos: $insumos");
  print("Incentivos: $incentivos");
}
