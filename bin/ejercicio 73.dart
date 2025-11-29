import 'dart:io';

void main() {
  Map<String, int> municipioCant = {};
  Map<String, int> ciudadTotal = {};
  Map<String, int> ciudadCrit = {};
  Map<String, int> estadoProfesionales = {};
  Map<String, int> estadoTotal = {};

  while (true) {
    stdout.write("Código municipio (0 para terminar): ");
    String mun = stdin.readLineSync()!;
    if (mun == "0") break;

    stdout.write("Código ciudad: ");
    String city = stdin.readLineSync()!;

    stdout.write("Código estado: ");
    String est = stdin.readLineSync()!;

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Nivel educación (N/B/S/P): ");
    String edu = stdin.readLineSync()!.toUpperCase();

    stdout.write("Situación (D/E): ");
    String sit = stdin.readLineSync()!.toUpperCase();

    municipioCant.putIfAbsent(mun, () => 0);
    ciudadTotal.putIfAbsent(city, () => 0);
    ciudadCrit.putIfAbsent(city, () => 0);
    estadoProfesionales.putIfAbsent(est, () => 0);
    estadoTotal.putIfAbsent(est, () => 0);

    estadoTotal[est] = estadoTotal[est]! + 1;

    if (sit == "D" && edu == "P") {
      estadoProfesionales[est] = estadoProfesionales[est]! + 1;
    }

    if (sit == "D" && edu == "N" && edad > 25) {
      municipioCant[mun] = municipioCant[mun]! + 1;
      ciudadCrit[city] = ciudadCrit[city]! + 1;
    }

    ciudadTotal[city] = ciudadTotal[city]! + 1;
  }

  print("\n--- Resultados por municipio ---");
  municipioCant.forEach((k, v) => print("Municipio $k → $v"));

  print("\n--- Ciudades +50% ---");
  ciudadTotal.forEach((city, tot) {
    if (city == "0") return;
    double porc = ciudadCrit[city]! * 100 / tot;
    if (porc > 50) print("Ciudad $city supera 50%");
  });

  print("\n--- Estado mayor % profesionales desempleados ---");
  String estMax = "";
  double maxP = -1;

  estadoTotal.forEach((e, tot) {
    double porc = estadoProfesionales[e]! * 100 / tot;
    if (porc > maxP) {
      maxP = porc;
      estMax = e;
    }
  });

  print("Estado con mayor porcentaje: $estMax ($maxP%)");
}
