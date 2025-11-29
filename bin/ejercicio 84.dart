import 'dart:io';

void main() {
  stdout.write("Cantidad de proveedores N: ");
  int n = int.parse(stdin.readLineSync()!);

  List<String> proveedores = [];
  List<String> ciudades = [];
  List<int> articulos = [];

  for (int i = 0; i < n; i++) {
    stdout.write("\nNombre del proveedor ${i + 1}: ");
    proveedores.add(stdin.readLineSync()!);

    stdout.write("Ciudad del proveedor ${i + 1}: ");
    ciudades.add(stdin.readLineSync()!);

    stdout.write("Número de artículos del proveedor ${i + 1}: ");
    articulos.add(int.parse(stdin.readLineSync()!));
  }

  // Ordenar alfabéticamente por nombre manteniendo paralelismo
  List<int> indices = List.generate(n, (i) => i);
  indices.sort(
    (a, b) =>
        proveedores[a].toLowerCase().compareTo(proveedores[b].toLowerCase()),
  );

  List<String> provSorted = [];
  List<String> ciudadSorted = [];
  List<int> artSorted = [];

  for (var idx in indices) {
    provSorted.add(proveedores[idx]);
    ciudadSorted.add(ciudades[idx]);
    artSorted.add(articulos[idx]);
  }

  proveedores = provSorted;
  ciudades = ciudadSorted;
  articulos = artSorted;

  // Menú de operaciones
  while (true) {
    print("\n--- MENÚ PROVEEDORES ---");
    print("1) Consultar proveedor");
    print("2) Actualizar ciudad de un proveedor");
    print("3) Actualizar número de artículos de un proveedor");
    print("4) Listar todos");
    print("0) Salir");
    stdout.write("Opción: ");
    String opt = stdin.readLineSync()!;

    if (opt == "0") break;

    if (opt == "1") {
      stdout.write("Nombre del proveedor a consultar: ");
      String nombre = stdin.readLineSync()!;
      int idx = proveedores.indexWhere(
        (p) => p.toLowerCase() == nombre.toLowerCase(),
      );
      if (idx == -1) {
        print("Proveedor no encontrado.");
      } else {
        print(
          "Proveedor: ${proveedores[idx]}, Ciudad: ${ciudades[idx]}, Artículos: ${articulos[idx]}",
        );
      }
    } else if (opt == "2") {
      stdout.write("Nombre del proveedor a actualizar ciudad: ");
      String nombre = stdin.readLineSync()!;
      int idx = proveedores.indexWhere(
        (p) => p.toLowerCase() == nombre.toLowerCase(),
      );
      if (idx == -1) {
        print("Proveedor no encontrado.");
      } else {
        stdout.write("Nueva ciudad: ");
        String nueva = stdin.readLineSync()!;
        ciudades[idx] = nueva;
        print("Ciudad actualizada.");
      }
    } else if (opt == "3") {
      stdout.write("Nombre del proveedor a actualizar artículos: ");
      String nombre = stdin.readLineSync()!;
      int idx = proveedores.indexWhere(
        (p) => p.toLowerCase() == nombre.toLowerCase(),
      );
      if (idx == -1) {
        print("Proveedor no encontrado.");
      } else {
        stdout.write("Nuevo número de artículos: ");
        int nuevo = int.parse(stdin.readLineSync()!);
        articulos[idx] = nuevo;
        print("Artículos actualizados.");
      }
    } else if (opt == "4") {
      print("\nListado de proveedores (ordenado alfabéticamente):");
      for (int i = 0; i < proveedores.length; i++) {
        print(
          "${i + 1}. ${proveedores[i]} - Ciudad: ${ciudades[i]} - Artículos: ${articulos[i]}",
        );
      }
    } else {
      print("Opción inválida.");
    }
  }
}
