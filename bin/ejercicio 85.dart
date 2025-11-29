import 'dart:io';

void main() {
  stdout.write("Cantidad inicial de departamentos N: ");
  int n = int.parse(stdin.readLineSync()!);

  List<double> extension = [];
  List<double> precio = [];

  print(
    "Ingrese los departamentos (extensión en m2 y precio), ya deben venir ordenados por extensión ascendente.",
  );
  for (int i = 0; i < n; i++) {
    stdout.write("Extensión ${i + 1}: ");
    double ext = double.parse(stdin.readLineSync()!);
    stdout.write("Precio ${i + 1}: ");
    double pr = double.parse(stdin.readLineSync()!);
    extension.add(ext);
    precio.add(pr);
  }

  while (true) {
    print("\n--- MENÚ INMOBILIARIA ---");
    print(
      "1) Cliente solicita rentar (buscar y eliminar si coincide extensión y precio)",
    );
    print(
      "2) Vencimiento contrato - añadir departamento disponible (mantener orden por extensión)",
    );
    print("3) Listar departamentos disponibles");
    print("0) Salir");
    stdout.write("Opción: ");
    String opt = stdin.readLineSync()!;

    if (opt == "0") break;

    if (opt == "1") {
      stdout.write("Extensión solicitada: ");
      double ext = double.parse(stdin.readLineSync()!);
      stdout.write("Precio solicitado: ");
      double pr = double.parse(stdin.readLineSync()!);

      int idx = -1;
      for (int i = 0; i < extension.length; i++) {
        if (extension[i] == ext && precio[i] == pr) {
          idx = i;
          break;
        }
      }

      if (idx == -1) {
        print("No existe departamento con esa extensión y precio.");
      } else {
        extension.removeAt(idx);
        precio.removeAt(idx);
        print("Departamento alquilado y eliminado del inventario.");
      }
    } else if (opt == "2") {
      stdout.write("Extensión del departamento que queda disponible: ");
      double ext = double.parse(stdin.readLineSync()!);
      stdout.write("Precio del departamento: ");
      double pr = double.parse(stdin.readLineSync()!);

      // Insertar manteniendo orden ascendente por extension
      int pos = 0;
      while (pos < extension.length && extension[pos] < ext) {
        pos++;
      }
      extension.insert(pos, ext);
      precio.insert(pos, pr);
      print("Departamento agregado y arreglos actualizados.");
    } else if (opt == "3") {
      if (extension.isEmpty) {
        print("No hay departamentos disponibles.");
      } else {
        print("\nDeptos disponibles (ordenados por extensión):");
        for (int i = 0; i < extension.length; i++) {
          print("${i + 1}. Ext: ${extension[i]} m2  - Precio: ${precio[i]}");
        }
      }
    } else {
      print("Opción inválida.");
    }
  }
}
