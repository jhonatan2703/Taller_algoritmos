import 'dart:io';

void main() {
  stdout.write("Cantidad de clientes: ");
  int n = int.parse(stdin.readLineSync()!);

  // Datos principales
  List<int> codCliente = List.filled(n, 0);
  List<int> pagPend = List.filled(n, 0);
  List<double> montoPorPagare = List.filled(n, 0);

  // Nuevos vectores solicitados
  List<int> pagCancelados = List.filled(n, 0);
  List<double> totalPagado = List.filled(n, 0);

  print("\n=== CARGA DE DATOS ===");
  for (int i = 0; i < n; i++) {
    stdout.write("\nCódigo del cliente ${i + 1}: ");
    codCliente[i] = int.parse(stdin.readLineSync()!);

    stdout.write("Cantidad de pagarés pendientes: ");
    pagPend[i] = int.parse(stdin.readLineSync()!);

    stdout.write("Monto a cancelar por cada pagaré: ");
    montoPorPagare[i] = double.parse(stdin.readLineSync()!);
  }

  // -------------------------------
  // REGISTRO DE CANCELACIÓN DE PAGARÉS
  // -------------------------------
  print("\n=== REGISTRO DE CANCELACIÓN ===");
  while (true) {
    stdout.write("\nIngrese código del cliente (0 para terminar): ");
    int cod = int.parse(stdin.readLineSync()!);

    if (cod == 0) break;

    int index = codCliente.indexOf(cod);

    if (index == -1) {
      print(">>> El cliente NO existe.");
      continue;
    }

    print("Cliente encontrado. Pagarés pendientes: ${pagPend[index]}");

    stdout.write("Cantidad de pagarés a cancelar: ");
    int cancelar = int.parse(stdin.readLineSync()!);

    if (cancelar <= 0) {
      print(">>> Cantidad inválida.");
      continue;
    }

    if (cancelar > pagPend[index]) {
      print(">>> NO puede cancelar más pagarés de los que tiene.");
      continue;
    }

    // Registrar cancelación
    pagPend[index] -= cancelar;
    pagCancelados[index] += cancelar;
    totalPagado[index] += cancelar * montoPorPagare[index];

    print(">>> Pago registrado correctamente.");
  }

  // -------------------------------
  // GENERAR LISTADO ORDENADO
  // -------------------------------
  print("\n=== LISTADO FINAL (Ordenado por monto pagado) ===");

  // Crear índice para ordenar sin perder estructura paralela
  List<int> idx = List.generate(n, (i) => i);

  idx.sort((a, b) => totalPagado[b].compareTo(totalPagado[a]));

  print("\nCódigo | Pendientes | Cancelados | Total pagado");
  print("----------------------------------------------------");

  for (int i in idx) {
    if (pagCancelados[i] > 0) {
      print(
        "${codCliente[i]}   |   ${pagPend[i]}   |      ${pagCancelados[i]}      |   \$${totalPagado[i]}",
      );
    }
  }
}
