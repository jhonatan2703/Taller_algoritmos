import 'dart:io';

void main() {
  while (true) {
    stdout.write("Número de factura (0 para terminar): ");
    String num = stdin.readLineSync()!;
    if (num == "0") break;

    stdout.write("Cliente: ");
    String nom = stdin.readLineSync()!;

    stdout.write("Monto: ");
    double monto = double.parse(stdin.readLineSync()!);

    stdout.write("Días transcurridos: ");
    int dias = int.parse(stdin.readLineSync()!);

    double interes = 0, descuento = 0, total = monto;

    if (dias >= 60) {
      interes = monto * 0.08;
      total += interes;
    } else if (dias >= 31) {
      interes = monto * 0.06;
      total += interes;
    } else if (dias <= 15) {
      descuento = monto * 0.02;
      total -= descuento;
    }

    print("\nFactura: $num");
    print("Cliente: $nom");
    print("Monto base: $monto");
    print("Interés: $interes");
    print("Descuento: $descuento");
    print("Total a pagar: $total\n");
  }
}
