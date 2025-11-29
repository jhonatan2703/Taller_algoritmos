import 'dart:io';

void main() {
  print('CALCULADORA DE TASA DE INTERÉS ANUAL\n');

  // Tiempo fijo
  const int tiempo = 4; // años

  print("Ingresa el monto del préstamo (Capital en Bolívares):");
  double capital = double.parse(stdin.readLineSync()!);

  print("Ingresa el total de intereses pagados (en Bolívares):");
  double intereses = double.parse(stdin.readLineSync()!);

  // Fórmula del interés: I = (Capital × Tiempo × Razón) / 100
  // Despejando Razón: Razón = (I × 100) / (Capital × Tiempo)
  double tasaInteres = (intereses * 100) / (capital * tiempo);

  // Mostrar resultados
  print('\nDATOS DEL PRÉSTAMO:');
  print('Capital prestado: Bs. ${capital.toStringAsFixed(2)}');
  print('Tiempo: $tiempo años');
  print('Intereses pagados: Bs. ${intereses.toStringAsFixed(2)}');
  print('\nTASA DE INTERÉS ANUAL: ${tasaInteres.toStringAsFixed(2)}%');
}
