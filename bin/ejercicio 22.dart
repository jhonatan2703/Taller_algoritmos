import 'dart:io';

void main() {
  print('CALCULADORA DE RECARGO POR PAGO EN CUOTAS\n');

  const int numeroCuotas = 12;

  print("Ingresa el precio al contado (Bs.):");
  double precioContado = double.parse(stdin.readLineSync()!);

  print("Ingresa el valor de cada cuota (Bs.):");
  double valorCuota = double.parse(stdin.readLineSync()!);

  // Calcular el precio total con cuotas
  double precioConCuotas = numeroCuotas * valorCuota;

  // Calcular el recargo
  double recargo = precioConCuotas - precioContado;

  // Calcular el porcentaje de recargo
  double porcentajeRecargo = (recargo / precioContado) * 100;

  // Mostrar resultados
  print('\nOPCIONES DE PAGO:');
  print('Precio al contado: Bs. ${precioContado.toStringAsFixed(2)}');
  print(
    'Pago en cuotas: $numeroCuotas cuotas de Bs. ${valorCuota.toStringAsFixed(2)}',
  );
  print('\nTOTAL CON CUOTAS: Bs. ${precioConCuotas.toStringAsFixed(2)}');
  print('RECARGO: Bs. ${recargo.toStringAsFixed(2)}');
  print('\nPORCENTAJE DE RECARGO: ${porcentajeRecargo.toStringAsFixed(2)}%');
}
