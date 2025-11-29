import 'dart:io';

void main() {
  stdout.write("Número de personas: ");
  int n = int.parse(stdin.readLineSync()!);

  double sumNinos = 0, sumJovenes = 0, sumAdultos = 0, sumViejos = 0;
  int cNinos = 0, cJovenes = 0, cAdultos = 0, cViejos = 0;

  for (int i = 0; i < n; i++) {
    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Peso: ");
    double peso = double.parse(stdin.readLineSync()!);

    if (edad <= 12) {
      sumNinos += peso;
      cNinos++;
    } else if (edad <= 29) {
      sumJovenes += peso;
      cJovenes++;
    } else if (edad <= 59) {
      sumAdultos += peso;
      cAdultos++;
    } else {
      sumViejos += peso;
      cViejos++;
    }
  }

  print("Promedio niños: ${cNinos > 0 ? sumNinos / cNinos : 0}");
  print("Promedio jóvenes: ${cJovenes > 0 ? sumJovenes / cJovenes : 0}");
  print("Promedio adultos: ${cAdultos > 0 ? sumAdultos / cAdultos : 0}");
  print("Promedio viejos: ${cViejos > 0 ? sumViejos / cViejos : 0}");
}
