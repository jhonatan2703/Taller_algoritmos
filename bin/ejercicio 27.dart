import 'dart:io';
import 'dart:math';

void main() {
  print('IDENTIFICADOR DE FIGURAS GEOMÉTRICAS\n');

  print("Ingresa el valor 1:");
  double valor1 = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor 2:");
  double valor2 = double.parse(stdin.readLineSync()!);

  print("Ingresa el área a comparar (valor 3):");
  double areaComparar = double.parse(stdin.readLineSync()!);

  // Calcular área de cada figura posible
  double areaTriangulo = (valor1 * valor2) / 2;
  double areaCirculo = pi * pow(valor1, 2);
  double areaRectangulo = valor1 * valor2;

  // Tolerancia para comparación (debido a decimales)
  const double tolerancia = 0.01;

  print('\nANÁLISIS DE FIGURAS:');
  print('Valor 1: ${valor1.toStringAsFixed(2)}');
  print('Valor 2: ${valor2.toStringAsFixed(2)}');
  print('Área a comparar: ${areaComparar.toStringAsFixed(2)}');

  print('\nÁREAS CALCULADAS:');
  print('Triángulo (base×altura/2): ${areaTriangulo.toStringAsFixed(2)}');
  print('Círculo (π×radio²): ${areaCirculo.toStringAsFixed(2)}');
  print('Rectángulo (base×altura): ${areaRectangulo.toStringAsFixed(2)}');

  // Comparar con cada figura
  bool figuraEncontrada = false;

  if ((areaTriangulo - areaComparar).abs() < tolerancia) {
    print('\n✓ COINCIDENCIA ENCONTRADA');
    print('La figura es un TRIÁNGULO');
    print('Base: ${valor1.toStringAsFixed(2)}');
    print('Altura: ${valor2.toStringAsFixed(2)}');
    print('Área: ${areaTriangulo.toStringAsFixed(2)}');
    figuraEncontrada = true;
  } else if ((areaCirculo - areaComparar).abs() < tolerancia) {
    print('\n✓ COINCIDENCIA ENCONTRADA');
    print('La figura es un CÍRCULO');
    print('Radio: ${valor1.toStringAsFixed(2)}');
    print('π (pi): ${valor2.toStringAsFixed(2)}');
    print('Área: ${areaCirculo.toStringAsFixed(2)}');
    figuraEncontrada = true;
  } else if ((areaRectangulo - areaComparar).abs() < tolerancia) {
    print('\n✓ COINCIDENCIA ENCONTRADA');
    print('La figura es un RECTÁNGULO');
    print('Base: ${valor1.toStringAsFixed(2)}');
    print('Altura: ${valor2.toStringAsFixed(2)}');
    print('Área: ${areaRectangulo.toStringAsFixed(2)}');
    figuraEncontrada = true;
  }

  if (!figuraEncontrada) {
    print('\n✗ NO HAY COINCIDENCIA');
    print('Las medidas no corresponden a ninguna figura conocida');
  }
}
