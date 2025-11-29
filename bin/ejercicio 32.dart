import 'dart:io';
import 'dart:math';

void main() {
  print('EVALUADOR DE EXPRESIÓN MATEMÁTICA\n');
  print('Expresión: P³ + Q⁴ - 2P² > 680\n');

  print("Ingresa el valor de P:");
  int p = int.parse(stdin.readLineSync()!);

  print("Ingresa el valor de Q:");
  int q = int.parse(stdin.readLineSync()!);

  // Calcular cada término de la expresión
  int terminoP3 = pow(p, 3).toInt();
  int terminoQ4 = pow(q, 4).toInt();
  int termino2P2 = 2 * pow(p, 2).toInt();

  // Calcular el resultado de la expresión
  int resultadoExpresion = terminoP3 + terminoQ4 - termino2P2;

  print('\nCÁLCULO DE LA EXPRESIÓN:');
  print('P³ = $p³ = $terminoP3');
  print('Q⁴ = $q⁴ = $terminoQ4');
  print('2P² = 2 × $p² = $termino2P2');
  print(
    '\nResultado: $terminoP3 + $terminoQ4 - $termino2P2 = $resultadoExpresion',
  );

  // Evaluar si satisface la condición
  if (resultadoExpresion > 680) {
    print('\n✓ La expresión ES MAYOR que 680');
    print('Los valores P = $p y Q = $q SÍ satisfacen la expresión');
  } else {
    print('\n✗ La expresión NO es mayor que 680');
    print('Los valores P = $p y Q = $q NO satisfacen la expresión');
  }
}
