import 'dart:io';

void main() {
  int mujeres = 0, hombres = 0;
  int edadMujeres = 0, edadHombres = 0;

  int solterosH = 0, solterasM = 0;

  int cSoltero = 0, cCasado = 0, cViudo = 0, cDivorciado = 0;
  int total = 0;

  Map<String, int> especialidad = {};

  int mujeresAdultas = 0; // >21
  int hombresJovenes = 0; // 18-20

  while (true) {
    stdout.write("Sexo (M/F, FIN para terminar): ");
    String sexo = stdin.readLineSync()!.toUpperCase();
    if (sexo == "FIN") break;

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Estado civil (S/C/V/D): ");
    String ec = stdin.readLineSync()!.toUpperCase();

    stdout.write("Especialidad: ");
    String esp = stdin.readLineSync()!;

    total++;

    // Contadores
    if (sexo == "F") {
      mujeres++;
      edadMujeres += edad;
      if (edad > 21) mujeresAdultas++;
      if (ec == "S") solterasM++;
    } else {
      hombres++;
      edadHombres += edad;
      if (edad < 21 && edad > 17) hombresJovenes++;
      if (ec == "S") solterosH++;
    }

    // Estado civil
    if (ec == "S") {
      cSoltero++;
    } else if (ec == "C")
      cCasado++;
    else if (ec == "V")
      cViudo++;
    else if (ec == "D")
      cDivorciado++;

    // Especialidades
    especialidad[esp] = (especialidad[esp] ?? 0) + 1;
  }

  print("Promedio edad mujeres: ${mujeres == 0 ? 0 : edadMujeres / mujeres}");
  print("Promedio edad hombres: ${hombres == 0 ? 0 : edadHombres / hombres}");
  print("Cantidad mujeres: $mujeres, hombres: $hombres");

  print("Porcentaje solteros: ${cSoltero / total * 100}%");
  print("Porcentaje casados: ${cCasado / total * 100}%");
  print("Porcentaje viudos: ${cViudo / total * 100}%");
  print("Porcentaje divorciados: ${cDivorciado / total * 100}%");

  print("Especialidades:");
  especialidad.forEach((e, c) {
    print("$e: $c (${(c / total * 100).toStringAsFixed(2)}%)");
  });

  print("Mujeres adultas (>21): ${mujeresAdultas / total * 100}%");
  print("Hombres jóvenes (18-20): ${hombresJovenes / total * 100}%");

  print("Hombres solteros: $solterosH");
  print("Mujeres solteras: $solterasM");
}
