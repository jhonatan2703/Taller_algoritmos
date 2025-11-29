import 'dart:io';

void main() {
  stdout.write("Ingrese la cantidad en bolívares: ");
  int monto = int.parse(stdin.readLineSync()!);

  List<int> billetes = [
    50000,
    20000,
    10000,
    5000,
    2000,
    1000,
    500,
    100,
    50,
    20,
    10,
  ];

  print("\nDesglose:");
  for (int b in billetes) {
    int cantidad = monto ~/ b;
    monto %= b;
    print("Billetes de $b: $cantidad");
  }
}
