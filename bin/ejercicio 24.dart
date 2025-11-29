import 'dart:io';

void main() {
  print('CALCULADORA DE INVERSIÓN BANCARIA\n');

  print("Ingresa el capital invertido:");
  double capital = double.parse(stdin.readLineSync()!);

  print("Ingresa la tasa de interés anual (%):");
  double tasaInteres = double.parse(stdin.readLineSync()!);

  print("Ingresa el tiempo de inversión (años):");
  double tiempo = double.parse(stdin.readLineSync()!);

  // Calcular los intereses generados
  double intereses = (capital * tasaInteres * tiempo) / 100;

  print('\nRESULTADOS:');
  print('Capital invertido: \$${capital.toStringAsFixed(2)}');
  print('Tasa de interés: ${tasaInteres.toStringAsFixed(2)}% anual');
  print('Tiempo: ${tiempo.toStringAsFixed(1)} años');
  print('Intereses generados: \$${intereses.toStringAsFixed(2)}');

  // Estructura de decisión
  if (intereses > 7000) {
    // Si los intereses exceden $7000, se reinvierten
    double montoFinal = capital + intereses;
    print('\n✓ Los intereses exceden \$7000');
    print('DECISIÓN: Reinvertir los intereses');
    print('MONTO FINAL EN CUENTA: \$${montoFinal.toStringAsFixed(2)}');
  } else {
    // Si NO exceden $7000, NO se reinvierten
    print('\n✗ Los intereses NO exceden \$7000');
    print('DECISIÓN: NO reinvertir los intereses');
    print('MONTO EN CUENTA: \$${capital.toStringAsFixed(2)}');
    print('(Los intereses de \$${intereses.toStringAsFixed(2)} se retiran)');
  }
}
