import 'dart:io';

void main() {
  print('DISTRIBUCIÓN DE PRESUPUESTO - HOSPITAL RURAL\n');

  // Constantes de porcentajes por área
  const double porcentajeGinecologia = 0.40; // 40%
  const double porcentajeTraumatologia = 0.30; // 30%
  const double porcentajePediatria = 0.30; // 30%

  print("Ingresa el presupuesto anual total del hospital:");
  double presupuestoTotal = double.parse(stdin.readLineSync()!);

  // Calcular el presupuesto de cada área
  double presupuestoGinecologia = presupuestoTotal * porcentajeGinecologia;
  double presupuestoTraumatologia = presupuestoTotal * porcentajeTraumatologia;
  double presupuestoPediatria = presupuestoTotal * porcentajePediatria;

  // Mostrar resultados
  print('\nDISTRIBUCIÓN DEL PRESUPUESTO:');
  print('Presupuesto total: \$${presupuestoTotal.toStringAsFixed(2)}');
  print('\nGinecología (40%): \$${presupuestoGinecologia.toStringAsFixed(2)}');
  print(
    'Traumatología (30%): \$${presupuestoTraumatologia.toStringAsFixed(2)}',
  );
  print('Pediatría (30%): \$${presupuestoPediatria.toStringAsFixed(2)}');
}
