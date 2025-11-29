import 'dart:io';

void main() {
  print('SISTEMA DE ECUACIONES LINEALES 2x2\n');
  print('aX + bY = c');
  print('dX + eY = f\n');

  print("Ingresa el valor de a:");
  double a = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor de b:");
  double b = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor de c:");
  double c = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor de d:");
  double d = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor de e:");
  double e = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor de f:");
  double f = double.parse(stdin.readLineSync()!);

  // Calcular el determinante
  double determinante = (a * e) - (b * d);

  // Verificar si el sistema tiene solución única
  if (determinante == 0) {
    print('\nEl sistema no tiene solución única (determinante = 0)');
    return;
  }

  // Calcular X e Y usando las fórmulas
  double x = ((c * e) - (b * f)) / determinante;
  double y = ((a * f) - (c * d)) / determinante;

  // Mostrar resultados
  print('\nEcuaciones:');
  print('${a}X + ${b}Y = $c');
  print('${d}X + ${e}Y = $f');
  print('\nSolución:');
  print('X = ${x.toStringAsFixed(2)}');
  print('Y = ${y.toStringAsFixed(2)}');
}
