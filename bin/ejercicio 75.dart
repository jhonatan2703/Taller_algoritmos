import 'dart:io';

void main() {
  for (int persona = 1; persona <= 5; persona++) {
    stdout.write("Peso anterior de la persona $persona: ");
    double pesoAnterior = double.parse(stdin.readLineSync()!);

    double suma = 0;

    print("Ingrese los 10 pesos de las básculas:");
    for (int b = 1; b <= 10; b++) {
      stdout.write("Báscula $b: ");
      suma += double.parse(stdin.readLineSync()!);
    }

    double promedio = suma / 10;
    double diferencia = promedio - pesoAnterior;

    if (diferencia > 0) {
      print("SUBIÓ ${diferencia.toStringAsFixed(2)} kg\n");
    } else {
      print("BAJÓ ${diferencia.abs().toStringAsFixed(2)} kg\n");
    }
  }
}
