import 'dart:io';

void main() {
  stdout.write("Cantidad de alumnos N: ");
  int n = int.parse(stdin.readLineSync()!);

  List<String> nombres = [];
  List<List<double>> notas = [];
  List<double> promedios = [];

  for (int i = 0; i < n; i++) {
    stdout.write("\nNombre del alumno ${i + 1}: ");
    String nombre = stdin.readLineSync()!;
    nombres.add(nombre);

    List<double> arrNotas = [];
    print("Ingrese 5 notas separadas (ej: 16 14 15 13 09):");
    List<String> partes = stdin.readLineSync()!.trim().split(RegExp(r'\s+'));
    // Si el usuario no ingresó 5 notas en una línea, solicitar individualmente
    if (partes.length < 5) {
      arrNotas = [];
      for (int j = 0; j < 5; j++) {
        stdout.write("Nota ${j + 1}: ");
        arrNotas.add(double.parse(stdin.readLineSync()!));
      }
    } else {
      for (int j = 0; j < 5; j++) {
        arrNotas.add(double.parse(partes[j]));
      }
    }
    notas.add(arrNotas);

    double suma = arrNotas.reduce((a, b) => a + b);
    double prom = suma / arrNotas.length;
    promedios.add(prom);
  }

  // Promedio de la clase
  double promedioClase =
      promedios.reduce((a, b) => a + b) /
      (promedios.isEmpty ? 1 : promedios.length);

  // Conteos
  int menorQue = promedios.where((p) => p < promedioClase).length;
  int mayorQue = promedios.where((p) => p > promedioClase).length;

  // Mostrar resultados
  print("\nN°\tNombre\t\tPromedio");
  for (int i = 0; i < n; i++) {
    print("${i + 1}\t${nombres[i]}\t\t${promedios[i].toStringAsFixed(2)}");
  }

  print("\nPromedio de la clase: ${promedioClase.toStringAsFixed(2)}");
  print("Alumnos con promedio menor que la clase: $menorQue");
  print("Alumnos con promedio mayor que la clase: $mayorQue");
}
