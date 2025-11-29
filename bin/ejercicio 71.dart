import 'dart:io';

void main() {
  int total = 0;
  int tachira = 0, distrito = 0;
  int g1 = 0, g2 = 0, g3 = 0, g4 = 0;
  int ninos = 0, ninas = 0;

  while (true) {
    stdout.write("Sexo (M/F) (* para terminar): ");
    String sexo = stdin.readLineSync()!.toUpperCase();
    if (sexo == "*") break;

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Orfanatorio: ");
    String orf = stdin.readLineSync()!.toUpperCase();

    stdout.write("Estado: ");
    String estado = stdin.readLineSync()!.toUpperCase();

    total++;

    if (estado == "TACHIRA") tachira++;
    if (estado == "DISTRITO CAPITAL") distrito++;

    if (edad < 1) {
      g1++;
    } else if (edad <= 3)
      g2++;
    else if (edad <= 6)
      g3++;
    else
      g4++;

    if (sexo == "M") {
      ninos++;
    } else {
      ninas++;
    }
  }

  print("Porcentaje Táchira: ${tachira * 100 / total}%");
  print("Porcentaje Distrito Capital: ${distrito * 100 / total}%");
  print("Grupo1: $g1  Grupo2: $g2  Grupo3: $g3  Grupo4: $g4");
  print("Niños: $ninos  Niñas: $ninas");
  print("Porcentaje Niños: ${ninos * 100 / total}%");
  print("Porcentaje Niñas: ${ninas * 100 / total}%");
}
