import 'dart:io';

void main() {
  print('CALCULADORA DE PORCENTAJE DE DESCUENTO\n');

  print("Ingresa el precio de venta al público (PVP):");
  double pvp = double.parse(stdin.readLineSync()!);

  print("Ingresa el precio final pagado:");
  double precioFinal = double.parse(stdin.readLineSync()!);

  // Calcular el monto del descuento
  double montoDescuento = pvp - precioFinal;

  // Calcular el porcentaje de descuento
  double porcentajeDescuento = (montoDescuento / pvp) * 100;

  // Mostrar resultados
  print('\nRESUMEN:');
  print('Precio de venta al público (PVP): \$${pvp.toStringAsFixed(2)}');
  print('Precio final pagado: \$${precioFinal.toStringAsFixed(2)}');
  print('Descuento aplicado: \$${montoDescuento.toStringAsFixed(2)}');
  print('PORCENTAJE DE DESCUENTO: ${porcentajeDescuento.toStringAsFixed(2)}%');
}
