import 'dart:io';

void main() {
  print('SISTEMA DE COBRO - GASOLINERA\n');

  // Constantes
  const double litrosPorGalon = 3.785;
  const double precioPorLitro = 100.0; // Bolívares

  print("Ingresa la cantidad de galones surtidos:");
  double galonesSurtidos = double.parse(stdin.readLineSync()!);

  // Convertir galones a litros
  double litrosSurtidos = galonesSurtidos * litrosPorGalon;

  // Calcular el monto total a cobrar
  double montoTotal = litrosSurtidos * precioPorLitro;

  // Mostrar resultados
  print('\nTICKET DE COMPRA:');
  print('Galones surtidos: ${galonesSurtidos.toStringAsFixed(2)} gal');
  print('Equivalente en litros: ${litrosSurtidos.toStringAsFixed(2)} L');
  print('Precio por litro: Bs. ${precioPorLitro.toStringAsFixed(2)}');
  print('\nMONTO TOTAL A COBRAR: Bs. ${montoTotal.toStringAsFixed(2)}');
}
