import 'dart:io';

void main() {
  int total = 0;
  int agricola = 0;
  int mineraSur = 0;
  int totalMinera = 0;

  int sumaTrabA = 0, sumaTrabM = 0, sumaTrabI = 0;
  int contA = 0, contM = 0, contI = 0;

  int surIndustriales = 0;
  int maxIndustriales = -1;
  String locMaxIndustriales = "";

  while (true) {
    stdout.write("Actividad (A/M/I, FIN para terminar): ");
    String act = stdin.readLineSync()!.toUpperCase();
    if (act == "FIN") break;

    stdout.write("Localización (N/S/E/O): ");
    String loc = stdin.readLineSync()!.toUpperCase();

    stdout.write("Trabajadores: ");
    int trab = int.parse(stdin.readLineSync()!);

    total++;

    if (act == "A") {
      agricola++;
      sumaTrabA += trab;
      contA++;
    }
    if (act == "M") {
      totalMinera++;
      if (loc == "S") mineraSur++;
      sumaTrabM += trab;
      contM++;
    }
    if (act == "I") {
      if (loc == "S") surIndustriales++;
      sumaTrabI += trab;
      contI++;
    }
  }

  print("Porcentaje empresas agrícolas: ${(agricola / total) * 100}%");
  print(
    "Porcentaje mineras del sur: ${totalMinera == 0 ? 0 : mineraSur / totalMinera * 100}%",
  );
  print(
    "Promedio trabajadores agrícolas: ${contA == 0 ? 0 : sumaTrabA / contA}",
  );
  print("Promedio trabajadores mineras: ${contM == 0 ? 0 : sumaTrabM / contM}");
  print(
    "Promedio trabajadores industriales: ${contI == 0 ? 0 : sumaTrabI / contI}",
  );
}
