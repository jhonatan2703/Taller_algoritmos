import 'dart:io';

void main() {
  print('CALCULADORA DE GANANCIA - MAYORISTA DE NARANJAS\n');

  print("Ingresa el número total de naranjas:");
  int totalNaranjas = int.parse(stdin.readLineSync()!);

  print("Ingresa el precio por docena (Bs.):");
  double precioPorDocena = double.parse(stdin.readLineSync()!);

  print("Ingresa el total obtenido en la venta (Bs.):");
  double totalVenta = double.parse(stdin.readLineSync()!);

  // Calcular el número de docenas
  double docenas = totalNaranjas / 12;

  // Calcular la inversión inicial (costo de compra)
  double inversion = docenas * precioPorDocena;

  // Calcular la ganancia
  double ganancia = totalVenta - inversion;

  // Calcular el porcentaje de ganancia
  double porcentajeGanancia = (ganancia / inversion) * 100;

  // Mostrar resultados
  print('\nDATOS DE LA OPERACIÓN:');
  print('Total de naranjas: $totalNaranjas');
  print('Docenas: ${docenas.toStringAsFixed(2)}');
  print('Precio por docena: Bs. ${precioPorDocena.toStringAsFixed(2)}');
  print('\nINVERSIÓN INICIAL: Bs. ${inversion.toStringAsFixed(2)}');
  print('TOTAL OBTENIDO EN VENTA: Bs. ${totalVenta.toStringAsFixed(2)}');
  print('GANANCIA: Bs. ${ganancia.toStringAsFixed(2)}');
  print('\nPORCENTAJE DE GANANCIA: ${porcentajeGanancia.toStringAsFixed(2)}%');
}
