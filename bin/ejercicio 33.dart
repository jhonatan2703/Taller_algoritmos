import 'dart:io';

void main() {
  // Solicitar nombre
  stdout.write("Ingrese el nombre del cliente: ");
  String nombre = stdin.readLineSync()!;

  // Solicitar monto de compra
  stdout.write("Ingrese el monto de la compra: ");
  double monto = double.parse(stdin.readLineSync()!);

  double descuento = 0;

  // Aplicar reglas del descuento
  if (monto < 500) {
    descuento = 0;
  } else if (monto <= 1000) {
    descuento = monto * 0.05;
  } else if (monto <= 7000) {
    descuento = monto * 0.11;
  } else if (monto <= 15000) {
    descuento = monto * 0.18;
  } else {
    descuento = monto * 0.25;
  }

  double totalPagar = monto - descuento;

  // Mostrar resultados
  print("\n----- FACTURA -----");
  print("Cliente: $nombre");
  print("Monto de compra: \$${monto.toStringAsFixed(2)}");
  print("Descuento aplicado: \$${descuento.toStringAsFixed(2)}");
  print("Total a pagar: \$${totalPagar.toStringAsFixed(2)}");
}
