import 'dart:io';

void main() {
  stdout.write("Cantidad de espectáculos: ");
  int n = int.parse(stdin.readLineSync()!);

  List<String> nombres = [];
  List<double> ingresos = [];
  List<int> asistentes = [];
  List<double> gastos = [];

  for (int i = 0; i < n; i++) {
    stdout.write("\nNombre del espectáculo ${i + 1}: ");
    nombres.add(stdin.readLineSync()!);

    stdout.write("Ingresos en Bs: ");
    ingresos.add(double.parse(stdin.readLineSync()!));

    stdout.write("Cantidad de asistentes: ");
    asistentes.add(int.parse(stdin.readLineSync()!));

    stdout.write("Gastos en Bs: ");
    gastos.add(double.parse(stdin.readLineSync()!));
  }

  // a) Espectáculos con pérdidas
  print("\n=== ESPECTÁCULOS CON PÉRDIDAS ===");
  bool huboPerdida = false;
  for (int i = 0; i < n; i++) {
    if (gastos[i] > ingresos[i]) {
      print("${nombres[i]} (Pérdida: ${gastos[i] - ingresos[i]})");
      huboPerdida = true;
    }
  }
  if (!huboPerdida) print("Ninguno generó pérdidas.");

  // b) Espectáculo con mayor ganancia
  double mayorGanancia = double.negativeInfinity;
  int idxMayor = 0;

  for (int i = 0; i < n; i++) {
    double ganancia = ingresos[i] - gastos[i];
    if (ganancia > mayorGanancia) {
      mayorGanancia = ganancia;
      idxMayor = i;
    }
  }

  print(
    "\nEspectáculo con mayor ganancia: ${nombres[idxMayor]} (Ganancia: $mayorGanancia)",
  );

  // c) Verificar exceso de entradas vendidas
  stdout.write("\nCantidad máxima permitida de entradas: ");
  int maxEntradas = int.parse(stdin.readLineSync()!);

  bool exceso = asistentes.any((a) => a > maxEntradas);

  if (exceso) {
    print("Hubo al menos un espectáculo que excedió el límite de entradas.");
  } else {
    print("Todos los espectáculos respetaron el límite de entradas.");
  }
}
