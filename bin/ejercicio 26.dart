import 'dart:io';
import 'dart:math';

void main() {
  print('CALCULADORA DE EXPRESIONES CONDICIONALES\n');

  print("Ingresa el valor de A:");
  int a = int.parse(stdin.readLineSync()!);

  print("Ingresa el valor de B:");
  int b = int.parse(stdin.readLineSync()!);

  print("Ingresa el valor de C:");
  int c = int.parse(stdin.readLineSync()!);

  print("Ingresa el valor de D:");
  int d = int.parse(stdin.readLineSync()!);

  double resultado;

  if (d == 0) {
    // Si D = 0: (A - C)²
    resultado = pow(a - c, 2).toDouble();
    print('\nCondición: D = 0');
    print('Expresión: (A - C)²');
    print(
      'Cálculo: ($a - $c)² = ${(a - c)}² = ${resultado.toStringAsFixed(2)}',
    );
  } else if (d > 0) {
    // Si D > 0: (A - B)³ / D
    resultado = pow(a - b, 3) / d;
    print('\nCondición: D > 0');
    print('Expresión: (A - B)³ / D');
    print(
      'Cálculo: ($a - $b)³ / $d = ${pow(a - b, 3)} / $d = ${resultado.toStringAsFixed(2)}',
    );
  } else {
    // Si D < 0: No hay expresión definida
    print('\nCondición: D < 0');
    print('No hay expresión definida para este caso');
    return;
  }

  print('\nRESULTADO: ${resultado.toStringAsFixed(2)}');
}
