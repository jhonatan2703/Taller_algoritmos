import 'dart:io';

void main() {
  stdout.write("Cantidad de profesores: ");
  int n = int.parse(stdin.readLineSync()!);

  List<String> nombres = [];
  List<String> sexos = [];
  List<int> edades = [];

  for (int i = 0; i < n; i++) {
    stdout.write("\nNombre del profesor ${i + 1}: ");
    nombres.add(stdin.readLineSync()!);

    stdout.write("Sexo (M/F): ");
    sexos.add(stdin.readLineSync()!.toUpperCase());

    stdout.write("Edad: ");
    edades.add(int.parse(stdin.readLineSync()!));
  }

  // a) Edad promedio
  double promEdad = edades.reduce((a, b) => a + b) / n;

  // b) Profesor más joven
  int minEdad = edades.reduce((a, b) => a < b ? a : b);
  String profJoven = nombres[edades.indexOf(minEdad)];

  // c) Profesor con más edad
  int maxEdad = edades.reduce((a, b) => a > b ? a : b);
  String profMayor = nombres[edades.indexOf(maxEdad)];

  // d) Número de profesoras > promedio
  int profesorasMayorProm = 0;
  // e) Número de profesores < promedio
  int profesoresMenorProm = 0;

  for (int i = 0; i < n; i++) {
    if (sexos[i] == "F" && edades[i] > promEdad) profesorasMayorProm++;
    if (sexos[i] == "M" && edades[i] < promEdad) profesoresMenorProm++;
  }

  print("\n======== RESULTADOS ========");
  print("Edad promedio del grupo: ${promEdad.toStringAsFixed(2)}");
  print("Profesor más joven: $profJoven ($minEdad años)");
  print("Profesor con más edad: $profMayor ($maxEdad años)");
  print(
    "Número de profesoras con edad mayor al promedio: $profesorasMayorProm",
  );
  print(
    "Número de profesores con edad menor al promedio: $profesoresMenorProm",
  );
}
