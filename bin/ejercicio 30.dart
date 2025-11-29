import 'dart:io';

void main() {
  print("Ingresa el dígito A (miles):");
  int a = int.parse(stdin.readLineSync()!);

  print("Ingresa el dígito B (centenas):");
  int b = int.parse(stdin.readLineSync()!);

  print("Ingresa el dígito C (decenas):");
  int c = int.parse(stdin.readLineSync()!);

  print("Ingresa el dígito D (unidades):");
  int d = int.parse(stdin.readLineSync()!);

  // Formar el número N con los 4 dígitos
  int n = (a * 1000) + (b * 100) + (c * 10) + d;

  // Obtener las decenas y unidades
  int decenasUnidades = (c * 10) + d;

  // Decidir si redondear hacia arriba o abajo
  int resultado;

  if (decenasUnidades >= 50) {
    // Redondear hacia arriba
    resultado = (a * 1000) + ((b + 1) * 100);

    // Si b+1 = 10, debemos incrementar el millar
    if (b + 1 == 10) {
      resultado = ((a + 1) * 1000);
    }
  } else {
    // Redondear hacia abajo
    resultado = (a * 1000) + (b * 100);
  }

  print("\nNúmero original N: $n");
  print("Número redondeado a la centena: $resultado");
}
