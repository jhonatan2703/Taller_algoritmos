import 'dart:io';

void main() {
  stdout.write("Cantidad de obreros: ");
  int n = int.parse(stdin.readLineSync()!);

  stdout.write("Límite semanal establecido (unidades): ");
  int limite = int.parse(stdin.readLineSync()!);

  int obrerosCumplen = 0;
  String obreroMayor = "";
  int mayorProducido = -1;
  int produccionTotalBloquera = 0;

  for (int i = 1; i <= n; i++) {
    stdout.write("\nNombre del obrero $i: ");
    String nombre = stdin.readLineSync()!;

    int sumaSemanal = 0;

    print("Ingrese producción diaria (Lun a Sáb):");
    for (int d = 1; d <= 6; d++) {
      stdout.write("Día $d: ");
      int prodDia = int.parse(stdin.readLineSync()!);
      sumaSemanal += prodDia;
    }

    double porcentaje = (sumaSemanal * 100) / limite;

    print("\n--- Obrero: $nombre ---");
    print("Producción semanal: $sumaSemanal");
    print("Porcentaje respecto al límite: ${porcentaje.toStringAsFixed(2)}%\n");

    if (sumaSemanal >= limite) obrerosCumplen++;

    if (sumaSemanal > mayorProducido) {
      mayorProducido = sumaSemanal;
      obreroMayor = nombre;
    }

    produccionTotalBloquera += sumaSemanal;
  }

  print("\n========== RESULTADOS GENERALES ==========\n");
  print(
    "Porcentaje de obreros que cumplieron o superaron el límite: "
    "${(obrerosCumplen * 100) / n}%",
  );

  print("Obrero que más produjo: $obreroMayor con $mayorProducido bloques");

  print(
    "Producción promedio semanal de la bloquera: "
    "${produccionTotalBloquera / n}",
  );
}
