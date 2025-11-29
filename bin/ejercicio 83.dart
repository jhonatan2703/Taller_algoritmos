import 'dart:io';

void main() {
  stdout.write("Cantidad de centros turísticos N: ");
  int n = int.parse(stdin.readLineSync()!);

  List<String> CT = List.filled(n, '');
  List<int> sencillas = List.filled(n, 0);
  List<int> dobles = List.filled(n, 0);
  List<int> TR = List.filled(n, 0);

  for (int i = 0; i < n; i++) {
    stdout.write("\nNombre del centro ${i + 1}: ");
    CT[i] = stdin.readLineSync()!;

    stdout.write("Número de habitaciones sencillas del centro ${i + 1}: ");
    sencillas[i] = int.parse(stdin.readLineSync()!);

    stdout.write("Número de habitaciones dobles del centro ${i + 1}: ");
    dobles[i] = int.parse(stdin.readLineSync()!);

    stdout.write("Número de restaurantes (TR) del centro ${i + 1}: ");
    TR[i] = int.parse(stdin.readLineSync()!);
  }

  // a) Centro con más restaurantes
  int idxMaxTR = 0;
  for (int i = 1; i < n; i++) {
    if (TR[i] > TR[idxMaxTR]) idxMaxTR = i;
  }
  print(
    "\nCentro con más restaurantes: ${CT[idxMaxTR]} (Restaurantes: ${TR[idxMaxTR]})",
  );

  // b) Centro con más habitaciones (sencillas, dobles y total)
  int idxMaxS = 0, idxMaxD = 0, idxMaxTotal = 0;
  for (int i = 1; i < n; i++) {
    if (sencillas[i] > sencillas[idxMaxS]) idxMaxS = i;
    if (dobles[i] > dobles[idxMaxD]) idxMaxD = i;
    if ((sencillas[i] + dobles[i]) >
        (sencillas[idxMaxTotal] + dobles[idxMaxTotal])) {
      idxMaxTotal = i;
    }
  }
  print("Más habitaciones sencillas: ${CT[idxMaxS]} (${sencillas[idxMaxS]})");
  print("Más habitaciones dobles: ${CT[idxMaxD]} (${dobles[idxMaxD]})");
  print(
    "Más habitaciones en total: ${CT[idxMaxTotal]} (${sencillas[idxMaxTotal] + dobles[idxMaxTotal]})",
  );

  // c) Dado nombre, informar cuántas habitaciones tiene
  stdout.write(
    "\nIngrese el nombre de un centro para consultar habitaciones: ",
  );
  String buscado = stdin.readLineSync()!;
  int pos = CT.indexWhere((x) => x.toLowerCase() == buscado.toLowerCase());
  if (pos == -1) {
    print("Centro no encontrado.");
  } else {
    print(
      "Centro: ${CT[pos]} -> Sencillas: ${sencillas[pos]}, Dobles: ${dobles[pos]}, Total: ${sencillas[pos] + dobles[pos]}",
    );
  }
}
