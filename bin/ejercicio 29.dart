import 'dart:io';

void main() {
  print('SISTEMA DE INCENTIVOS PARA VENDEDORES\n');

  print("Ingresa el salario mensual base de los vendedores:");
  double salarioBase = double.parse(stdin.readLineSync()!);

  print("\nIngresa las ventas del Departamento 1:");
  double ventasDep1 = double.parse(stdin.readLineSync()!);

  print("Ingresa las ventas del Departamento 2:");
  double ventasDep2 = double.parse(stdin.readLineSync()!);

  print("Ingresa las ventas del Departamento 3:");
  double ventasDep3 = double.parse(stdin.readLineSync()!);

  // Calcular ventas totales
  double ventasTotales = ventasDep1 + ventasDep2 + ventasDep3;

  // Calcular el umbral del 33%
  double umbral = ventasTotales * 0.33;

  // Calcular incentivo (20% del salario)
  double incentivo = salarioBase * 0.20;

  // Calcular porcentaje de participación de cada departamento
  double porcentajeDep1 = (ventasDep1 / ventasTotales) * 100;
  double porcentajeDep2 = (ventasDep2 / ventasTotales) * 100;
  double porcentajeDep3 = (ventasDep3 / ventasTotales) * 100;

  print('\n════════════════════════════════════════');
  print('ANÁLISIS DE VENTAS');
  print('════════════════════════════════════════');
  print('Ventas totales: \$${ventasTotales.toStringAsFixed(2)}');
  print('Umbral para incentivo (33%): \$${umbral.toStringAsFixed(2)}');
  print('Salario base: \$${salarioBase.toStringAsFixed(2)}');
  print('Incentivo (20% del salario): \$${incentivo.toStringAsFixed(2)}');

  print('\n════════════════════════════════════════');
  print('DEPARTAMENTO 1:');
  print('════════════════════════════════════════');
  print('Ventas: \$${ventasDep1.toStringAsFixed(2)}');
  print('Porcentaje de ventas: ${porcentajeDep1.toStringAsFixed(2)}%');

  if (ventasDep1 > umbral) {
    double pagoTotalDep1 = salarioBase + incentivo;
    print('✓ EXCEDE el 33% - RECIBE INCENTIVO');
    print('Salario: \$${salarioBase.toStringAsFixed(2)}');
    print('Incentivo: \$${incentivo.toStringAsFixed(2)}');
    print('TOTAL A RECIBIR: \$${pagoTotalDep1.toStringAsFixed(2)}');
  } else {
    print('✗ NO excede el 33% - SIN INCENTIVO');
    print('TOTAL A RECIBIR: \$${salarioBase.toStringAsFixed(2)}');
  }

  print('\n════════════════════════════════════════');
  print('DEPARTAMENTO 2:');
  print('════════════════════════════════════════');
  print('Ventas: \$${ventasDep2.toStringAsFixed(2)}');
  print('Porcentaje de ventas: ${porcentajeDep2.toStringAsFixed(2)}%');

  if (ventasDep2 > umbral) {
    double pagoTotalDep2 = salarioBase + incentivo;
    print('✓ EXCEDE el 33% - RECIBE INCENTIVO');
    print('Salario: \$${salarioBase.toStringAsFixed(2)}');
    print('Incentivo: \$${incentivo.toStringAsFixed(2)}');
    print('TOTAL A RECIBIR: \$${pagoTotalDep2.toStringAsFixed(2)}');
  } else {
    print('✗ NO excede el 33% - SIN INCENTIVO');
    print('TOTAL A RECIBIR: \$${salarioBase.toStringAsFixed(2)}');
  }

  print('\n════════════════════════════════════════');
  print('DEPARTAMENTO 3:');
  print('════════════════════════════════════════');
  print('Ventas: \$${ventasDep3.toStringAsFixed(2)}');
  print('Porcentaje de ventas: ${porcentajeDep3.toStringAsFixed(2)}%');

  if (ventasDep3 > umbral) {
    double pagoTotalDep3 = salarioBase + incentivo;
    print('✓ EXCEDE el 33% - RECIBE INCENTIVO');
    print('Salario: \$${salarioBase.toStringAsFixed(2)}');
    print('Incentivo: \$${incentivo.toStringAsFixed(2)}');
    print('TOTAL A RECIBIR: \$${pagoTotalDep3.toStringAsFixed(2)}');
  } else {
    print('✗ NO excede el 33% - SIN INCENTIVO');
    print('TOTAL A RECIBIR: \$${salarioBase.toStringAsFixed(2)}');
  }
}
