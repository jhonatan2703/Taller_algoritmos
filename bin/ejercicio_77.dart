import 'dart:io';

void main() {
  const int estadosCantidad = 5;

  String estadoMayor = "";
  int mayorPoblacion = -1;

  String estadoMenor = "";
  int menorPoblacion = 999999999;

  int totalPoblacion5Estados = 0;

  // Procesar los 5 estados
  for (int i = 1; i <= estadosCantidad; i++) {
    stdout.write("\nNombre del estado $i: ");
    String nombreEstado = stdin.readLineSync()!;

    stdout.write("Cantidad de municipios del estado $nombreEstado: ");
    int municipios = int.parse(stdin.readLineSync()!);

    int sumaEstado = 0;

    for (int m = 1; m <= municipios; m++) {
      stdout.write("Habitantes del municipio $m: ");
      int hab = int.parse(stdin.readLineSync()!);
      sumaEstado += hab;
    }

    print("Total habitantes del estado $nombreEstado: $sumaEstado\n");

    totalPoblacion5Estados += sumaEstado;

    // Mayor
    if (sumaEstado > mayorPoblacion) {
      mayorPoblacion = sumaEstado;
      estadoMayor = nombreEstado;
    }

    // Menor
    if (sumaEstado < menorPoblacion) {
      menorPoblacion = sumaEstado;
      estadoMenor = nombreEstado;
    }
  }

  // Resultados finales
  print("\n========== RESULTADOS ==========\n");

  print(
    "Estado con MAYOR población: $estadoMayor ($mayorPoblacion habitantes)",
  );
  print(
    "Estado con MENOR población: $estadoMenor ($menorPoblacion habitantes)",
  );

  stdout.write("\nIngrese el total de habitantes del país: ");
  int totalPais = int.parse(stdin.readLineSync()!);

  double porcentaje = (totalPoblacion5Estados * 100) / totalPais;
  print(
    "Porcentaje que representan los 5 estados: ${porcentaje.toStringAsFixed(2)}%",
  );

  double promedio = totalPoblacion5Estados / estadosCantidad;
  print("Promedio de habitantes por estado: $promedio");
}
