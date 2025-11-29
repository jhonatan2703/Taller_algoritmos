import 'dart:io';

void main() {
  print('CALCULADORA DE PIEZAS Y DESPERDICIO DE LÁMINA\n');

  // Datos de la lámina
  const double largoLamina = 4.0; // metros
  const double anchoLamina = 1.5; // metros

  print("Ingresa el área que consume una pieza (metros cuadrados):");
  double areaPorPieza = double.parse(stdin.readLineSync()!);

  // Calcular área total de la lámina
  double areaTotal = largoLamina * anchoLamina;

  // Calcular cuántas piezas se pueden fabricar
  int numeroPiezas = (areaTotal ~/ areaPorPieza);

  // Calcular el área utilizada
  double areaUtilizada = numeroPiezas * areaPorPieza;

  // Calcular el desperdicio
  double desperdicio = areaTotal - areaUtilizada;

  // Calcular porcentaje de desperdicio
  double porcentajeDesperdicio = (desperdicio / areaTotal) * 100;

  // Mostrar resultados
  print('\nDATOS DE LA LÁMINA:');
  print('Dimensiones: ${largoLamina}m x ${anchoLamina}m');
  print('Área total: ${areaTotal.toStringAsFixed(2)} m²');
  print('\nCONSUMO POR PIEZA:');
  print('Área por pieza: ${areaPorPieza.toStringAsFixed(2)} m²');
  print('\nRESULTADOS:');
  print('Piezas fabricadas: $numeroPiezas');
  print('Área utilizada: ${areaUtilizada.toStringAsFixed(2)} m²');
  print(
    'Desperdicio: ${desperdicio.toStringAsFixed(2)} m² (${porcentajeDesperdicio.toStringAsFixed(1)}%)',
  );
}
