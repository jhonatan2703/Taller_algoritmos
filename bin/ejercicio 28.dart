import 'dart:io';

void main() {
  print('CALCULADORA DE FINANCIAMIENTO EMPRESARIAL\n');

  print("Ingresa el número de piezas a comprar:");
  int numeroPiezas = int.parse(stdin.readLineSync()!);

  print("Ingresa el precio por pieza:");
  double precioPorPieza = double.parse(stdin.readLineSync()!);

  // Calcular monto total de la compra
  double montoTotal = numeroPiezas * precioPorPieza;

  // Variables para los cálculos
  double inversionPropia;
  double prestamoBanco;
  double creditoFabricante;
  double intereses;

  print('\nMONTO TOTAL DE LA COMPRA: \$${montoTotal.toStringAsFixed(2)}');

  if (montoTotal > 500000) {
    // Compra mayor a $500000
    print('\nESCENARIO: Compra excede \$500,000\n');

    inversionPropia = montoTotal * 0.55;
    prestamoBanco = montoTotal * 0.30;
    creditoFabricante = montoTotal * 0.15;
    intereses = creditoFabricante * 0.20;

    print('DISTRIBUCIÓN DEL FINANCIAMIENTO:');
    print('Inversión propia (55%): \$${inversionPropia.toStringAsFixed(2)}');
    print('Préstamo del banco (30%): \$${prestamoBanco.toStringAsFixed(2)}');
    print(
      'Crédito al fabricante (15%): \$${creditoFabricante.toStringAsFixed(2)}',
    );
    print('\nINTERESES DEL CRÉDITO (20%): \$${intereses.toStringAsFixed(2)}');
    print(
      '\nTOTAL A PAGAR AL FABRICANTE: \$${(creditoFabricante + intereses).toStringAsFixed(2)}',
    );
  } else {
    // Compra menor o igual a $500000
    print('\nESCENARIO: Compra NO excede \$500,000\n');

    inversionPropia = montoTotal * 0.70;
    prestamoBanco = 0;
    creditoFabricante = montoTotal * 0.30;
    intereses = creditoFabricante * 0.20;

    print('DISTRIBUCIÓN DEL FINANCIAMIENTO:');
    print('Inversión propia (70%): \$${inversionPropia.toStringAsFixed(2)}');
    print(
      'Crédito al fabricante (30%): \$${creditoFabricante.toStringAsFixed(2)}',
    );
    print('\nINTERESES DEL CRÉDITO (20%): \$${intereses.toStringAsFixed(2)}');
    print(
      '\nTOTAL A PAGAR AL FABRICANTE: \$${(creditoFabricante + intereses).toStringAsFixed(2)}',
    );
  }

  // Resumen final
  double costoTotal = montoTotal + intereses;

  print('\n════════════════════════════════════════');
  print('RESUMEN FINAL:');
  print('════════════════════════════════════════');
  print('Monto de la compra: \$${montoTotal.toStringAsFixed(2)}');
  print('Inversión propia: \$${inversionPropia.toStringAsFixed(2)}');
  if (prestamoBanco > 0) {
    print('Préstamo del banco: \$${prestamoBanco.toStringAsFixed(2)}');
  }
  print('Crédito al fabricante: \$${creditoFabricante.toStringAsFixed(2)}');
  print('Intereses por crédito: \$${intereses.toStringAsFixed(2)}');
  print('────────────────────────────────────────');
  print('COSTO TOTAL: \$${costoTotal.toStringAsFixed(2)}');
  print('════════════════════════════════════════');
}
