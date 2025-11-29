import 'dart:io';

void main() {
  print('SISTEMA DE COBRO - ALQUILER DE AUTOMÓVILES\n');

  const double tarifaBase = 5000.0;
  const double tarifaMedia = 200.0; // Por km entre 300 y 1000
  const double tarifaAlta = 150.0; // Por km mayor a 1000

  print("Ingresa la distancia recorrida (en kilómetros):");
  double distancia = double.parse(stdin.readLineSync()!);

  double montoAPagar;
  String desglose;

  if (distancia <= 300) {
    // Tarifa fija hasta 300 km
    montoAPagar = tarifaBase;
    desglose =
        'Tarifa base (hasta 300 km): Bs. ${tarifaBase.toStringAsFixed(2)}';
  } else if (distancia > 300 && distancia <= 1000) {
    // Entre 300 y 1000 km
    double kmExtras = distancia - 300;
    double cargoExtra = kmExtras * tarifaMedia;
    montoAPagar = tarifaBase + cargoExtra;

    desglose = 'Tarifa base: Bs. ${tarifaBase.toStringAsFixed(2)}\n';
    desglose +=
        'Km extras (${kmExtras.toStringAsFixed(2)} km × Bs. $tarifaMedia): Bs. ${cargoExtra.toStringAsFixed(2)}';
  } else {
    // Mayor a 1000 km
    double kmRango1 = 700; // De 300 a 1000 km
    double cargoRango1 = kmRango1 * tarifaMedia;

    double kmRango2 = distancia - 1000;
    double cargoRango2 = kmRango2 * tarifaAlta;

    montoAPagar = tarifaBase + cargoRango1 + cargoRango2;

    desglose = 'Tarifa base: Bs. ${tarifaBase.toStringAsFixed(2)}\n';
    desglose +=
        'Km 301-1000 (700 km × Bs. $tarifaMedia): Bs. ${cargoRango1.toStringAsFixed(2)}\n';
    desglose +=
        'Km sobre 1000 (${kmRango2.toStringAsFixed(2)} km × Bs. $tarifaAlta): Bs. ${cargoRango2.toStringAsFixed(2)}';
  }

  print('\nDISTANCIA RECORRIDA: ${distancia.toStringAsFixed(2)} km');
  print('\nDESGLOSE DEL COBRO:');
  print(desglose);
  print('\nMONTO TOTAL A PAGAR: Bs. ${montoAPagar.toStringAsFixed(2)}');
}
