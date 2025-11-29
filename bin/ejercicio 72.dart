import 'dart:io';
import 'dart:math';

void main() {
  const double G = 6.67e-11;
  const double M = 5.97e24;

  double mayorF = -1, menorF = double.infinity;
  double sumaF = 0, sumaM = 0;
  double mayorM = -1;
  double minAlt = double.infinity, maxAlt = -1;
  int total = 0;

  while (true) {
    stdout.write("Masa del satélite (0 para terminar): ");
    double m = double.parse(stdin.readLineSync()!);
    if (m == 0) break;

    stdout.write("Altura en metros: ");
    double r = double.parse(stdin.readLineSync()!);

    double F = G * m * M / pow(r, 2);

    sumaF += F;
    sumaM += m;
    total++;

    if (F > mayorF) mayorF = F;
    if (F < menorF) menorF = F;
    if (m > mayorM) mayorM = m;
    if (r < minAlt) minAlt = r;
    if (r > maxAlt) maxAlt = r;
  }

  print("Mayor fuerza: $mayorF");
  print("Menor fuerza: $menorF");
  print("Promedio fuerza: ${sumaF / total}");
  print("Mayor masa: $mayorM");
  print("Promedio masa: ${sumaM / total}");
  print("Menor altura: $minAlt   Mayor altura: $maxAlt");
}
