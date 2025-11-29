import 'dart:io';

void main() {
  // --- Estructuras de almacenamiento ---
  Map<String, int> municipioCriticos =
      {}; // municipio → cantidad que cumple condición
  Map<String, int> ciudadCriticos =
      {}; // ciudad → cantidad que cumple condición
  Map<String, int> ciudadTotal = {}; // ciudad → total personas registradas

  Map<String, int> estadoProfesionalesDesemp =
      {}; // estado → profesionales desempleados
  Map<String, int> estadoTotal = {}; // estado → total personas

  print("Ingrese datos (edad, educación y situación).");
  print("Para terminar ingrese municipio = 0\n");

  while (true) {
    stdout.write("\nCódigo de municipio (0 para terminar): ");
    String municipio = stdin.readLineSync()!;
    if (municipio == "0") break;

    stdout.write("Código de ciudad: ");
    String ciudad = stdin.readLineSync()!;

    stdout.write("Código de estado: ");
    String estado = stdin.readLineSync()!;

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Nivel de educación (N/B/S/P): ");
    String educ = stdin.readLineSync()!.toUpperCase();

    stdout.write("Situación (D=desempleado / E=empleado): ");
    String sit = stdin.readLineSync()!.toUpperCase();

    // Inicializar claves en los mapas
    municipioCriticos.putIfAbsent(municipio, () => 0);
    ciudadCriticos.putIfAbsent(ciudad, () => 0);
    ciudadTotal.putIfAbsent(ciudad, () => 0);

    estadoProfesionalesDesemp.putIfAbsent(estado, () => 0);
    estadoTotal.putIfAbsent(estado, () => 0);

    // Acumular total por ciudad y estado
    ciudadTotal[ciudad] = ciudadTotal[ciudad]! + 1;
    estadoTotal[estado] = estadoTotal[estado]! + 1;

    // --- Condición de persona crítica ---
    if (sit == "D" && educ == "N" && edad > 25) {
      municipioCriticos[municipio] = municipioCriticos[municipio]! + 1;
      ciudadCriticos[ciudad] = ciudadCriticos[ciudad]! + 1;
    }

    // Profesionales desempleados
    if (educ == "P" && sit == "D") {
      estadoProfesionalesDesemp[estado] =
          estadoProfesionalesDesemp[estado]! + 1;
    }
  }

  // =========== RESULTADO 1: POR MUNICIPIO ===========
  print("\n=== PERSONAS CRÍTICAS POR MUNICIPIO ===");
  municipioCriticos.forEach((mun, cant) {
    print("Municipio $mun → $cant personas");
  });

  // =========== RESULTADO 2: CIUDADES > 50% ===========
  print("\n=== CIUDADES CON MÁS DEL 50% DE PERSONAS CRÍTICAS ===");
  ciudadTotal.forEach((city, total) {
    int crit = ciudadCriticos[city] ?? 0;
    double porcentaje = (crit * 100) / total;

    if (porcentaje > 50) {
      print("Ciudad $city → ${porcentaje.toStringAsFixed(2)}%");
    }
  });

  // =========== RESULTADO 3: ESTADO CON MAYOR % PROFESIONALES DESEMPLEADOS ===========
  String estadoMayor = "";
  double mayorPorc = -1;

  estadoTotal.forEach((est, tot) {
    int profDes = estadoProfesionalesDesemp[est] ?? 0;
    double porc = (profDes * 100) / tot;

    if (porc > mayorPorc) {
      mayorPorc = porc;
      estadoMayor = est;
    }
  });

  print("\n=== ESTADO CON MAYOR PORCENTAJE DE PROFESIONALES DESEMPLEADOS ===");
  print("Estado $estadoMayor → ${mayorPorc.toStringAsFixed(2)}%");
}
