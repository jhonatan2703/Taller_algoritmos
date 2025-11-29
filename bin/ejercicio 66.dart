import 'dart:io';

void main() {
  while (true) {
    stdout.write("Número de vuelo (FIN para terminar): ");
    String vuelo = stdin.readLineSync()!;
    if (vuelo.toUpperCase() == "FIN") break;

    stdout.write("Código abordo: ");
    String codigo = stdin.readLineSync()!;

    stdout.write("Nombre pasajero: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Cantidad de maletas: ");
    int n = int.parse(stdin.readLineSync()!);

    double totalPeso = 0;
    double totalPago = 0;
    double mayorPeso = -1;
    String maletaMayor = "";

    for (int i = 0; i < n; i++) {
      stdout.write("Código maleta: ");
      String cod = stdin.readLineSync()!;

      stdout.write("Peso maleta: ");
      double p = double.parse(stdin.readLineSync()!);

      totalPeso += p;

      double tarifa = 0;
      if (p > 15) {
        tarifa = 2500;
      } else if (p > 12)
        tarifa = 2000;
      else if (p > 9)
        tarifa = 1500;
      else if (p > 6)
        tarifa = 1200;
      else if (p > 3)
        tarifa = 600;

      totalPago += tarifa;

      if (p > mayorPeso) {
        mayorPeso = p;
        maletaMayor = cod;
      }
    }

    print("codigo: $codigo");
    print("Vuelo: $vuelo");
    print("Pasajero: $nombre");
    print("Total peso: $totalPeso");
    print("Monto total a pagar: $totalPago");
    print("Maleta más pesada: $maletaMayor ($mayorPeso kg)\n");
  }
}
