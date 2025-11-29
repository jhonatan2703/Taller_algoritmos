import 'dart:io';

void main() {
  int dias = 0;
  int errores = 0;
  double sumaMax = 0, sumaMin = 0;

  while (true) {
    stdout.write(
      "Temperatura máxima y mínima por cada dia registrado(ej: 25 18) o 0 0 para terminar: ",
    );
    String linea = stdin.readLineSync()!.trim();

    // Validar que existan dos valores
    List<String> partes = linea.split(" ");
    if (partes.length != 2) {
      print("❌ Error: Debes ingresar dos valores separados por espacio.\n");
      continue;
    }

    double max = double.tryParse(partes[0]) ?? -1000;
    double min = double.tryParse(partes[1]) ?? -1000;

    if (max == 0 && min == 0) break;

    // Validación de números incorrectos
    if (max < 14 || max > 30 || min < 14 || min > 30) {
      errores++;
    }

    dias++;
    sumaMax += max;
    sumaMin += min;
  }

  if (dias > 0) {
    print("Días registrados: $dias");
    print("Media máxima: ${sumaMax / dias}");
    print("Media mínima: ${sumaMin / dias}");
    print("Errores: $errores");
    print("Porcentaje errores: ${(errores / dias) * 100}%");
  } else {
    print("No se registraron datos.");
  }
}
