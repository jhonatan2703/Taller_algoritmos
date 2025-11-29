import 'dart:io';

void main() {
  double sumaProm = 0;
  double max = -1, min = 10;
  int maxN = 0, minN = 0;
  int menor3 = 0, mayor4 = 0, entre45y5 = 0;

  for (int i = 1; i <= 64; i++) {
    stdout.write("Total puntos del cuestionario $i: ");
    double pt = double.parse(stdin.readLineSync()!);

    double prom = pt / 23;

    sumaProm += prom;

    if (prom > max) {
      max = prom;
      maxN = i;
    }

    if (prom < min) {
      min = prom;
      minN = i;
    }

    if (prom < 3) menor3++;
    if (prom > 4) mayor4++;
    if (prom >= 4.5 && prom <= 5) entre45y5++;
  }

  print("Promedio general: ${sumaProm / 64}");
  print("Promedio más alto ($max) en instrumento $maxN");
  print("Promedio más bajo ($min) en instrumento $minN");
  print(
    "Porcentaje <3 respecto >4: ${mayor4 == 0 ? 0 : (menor3 / mayor4) * 100}%",
  );
  print("Porcentaje entre 4.5 y 5: ${(entre45y5 / 64) * 100}%");
}
