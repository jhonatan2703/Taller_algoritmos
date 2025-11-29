import 'dart:io';
import 'dart:math';

void main() {
  stdout.write("Ingrese lado A: ");
  double a = double.parse(stdin.readLineSync()!);

  stdout.write("Ingrese lado B: ");
  double b = double.parse(stdin.readLineSync()!);

  stdout.write("Ingrese lado C: ");
  double c = double.parse(stdin.readLineSync()!);

  // Verificar si es triángulo
  if (a + b > c && a + c > b && b + c > a) {
    print("Es un triángulo válido.");

    String tipo;
    if (a == b && b == c) {
      tipo = "Equilátero";
    } else if (a == b || a == c || b == c) {
      tipo = "Isósceles";
    } else {
      tipo = "Escaleno";
    }

    double s = (a + b + c) / 2;
    double area = sqrt(s * (s - a) * (s - b) * (s - c));

    print("Tipo: $tipo");
    print("Área: ${area.toStringAsFixed(2)}");
  } else {
    print("No es un triángulo.");
  }
}
