import 'dart:io';

void main() {
  print('CALCULADORA DE FACTURA DE LUZ ELÉCTRICA\n');

  print("Ingresa la lectura anterior (kWh):");
  double lecturaAnterior = double.parse(stdin.readLineSync()!);

  print("Ingresa la lectura actual (kWh):");
  double lecturaActual = double.parse(stdin.readLineSync()!);

  print("Ingresa el costo por kilovatio (kWh):");
  double costoPorKwh = double.parse(stdin.readLineSync()!);

  // Calcular el consumo en el mes
  double consumo = lecturaActual - lecturaAnterior;

  // Calcular el monto total a pagar
  double montoTotal = consumo * costoPorKwh;

  // Mostrar resultados
  print('\nRESUMEN DE FACTURA:');
  print('Lectura anterior: ${lecturaAnterior.toStringAsFixed(2)} kWh');
  print('Lectura actual: ${lecturaActual.toStringAsFixed(2)} kWh');
  print('Consumo del mes: ${consumo.toStringAsFixed(2)} kWh');
  print('Costo por kWh: \$${costoPorKwh.toStringAsFixed(2)}');
  print('\nMONTO TOTAL A PAGAR: \$${montoTotal.toStringAsFixed(2)}');
}
