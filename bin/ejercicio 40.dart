import 'dart:io';

void main() {
  stdout.write("Lectura anterior en khw: ");
  double anterior = double.parse(stdin.readLineSync()!);

  stdout.write("Lectura actual en  khw: ");
  double actual = double.parse(stdin.readLineSync()!);

  double consumo = actual - anterior;
  double costo = 0;

  if (consumo <= 100) {
    costo = consumo * 2.622;
  } else if (consumo <= 300) {
    costo = consumo * 79.78;
  } else if (consumo <= 500) {
    costo = consumo * 89.52;
  } else {
    costo = consumo * 97.95;
  }

  print("\nConsumo: $consumo kWh");
  print("Monto a pagar por luz + aseo: ${costo.toStringAsFixed(2)} Bs");
}
