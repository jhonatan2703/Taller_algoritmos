import 'dart:io';

void main() {
  stdout.write("Valor inicial (carro/terreno): ");
  double valor = double.parse(stdin.readLineSync()!);

  stdout.write("Devaluación del carro en 3 años (%): ");
  double dev = double.parse(stdin.readLineSync()!);

  stdout.write("Incremento del terreno en 3 años (%): ");
  double inc = double.parse(stdin.readLineSync()!);

  double devaluacion = valor * (dev / 100);
  double incremento = valor * (inc / 100);

  if (devaluacion <= incremento / 2) {
    print("Debe comprar el automóvil.");
  } else {
    print("Debe comprar el terreno.");
  }
}
