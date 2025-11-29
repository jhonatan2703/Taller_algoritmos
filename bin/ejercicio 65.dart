import 'dart:io';

void main() {
  while (true) {
    stdout.write("Nombre (FIN para terminar): ");
    String nombre = stdin.readLineSync()!;
    if (nombre.toUpperCase() == "FIN") break;

    stdout.write("Cédula: ");
    String ci = stdin.readLineSync()!;

    stdout.write("Tipo (1=obrero,2=admin,3=ejecutivo): ");
    int tipo = int.parse(stdin.readLineSync()!);

    stdout.write("Número de hijos: ");
    int hijos = int.parse(stdin.readLineSync()!);

    stdout.write("Asistencia en días: ");
    int dias = int.parse(stdin.readLineSync()!);

    double sueldo = (tipo == 1)
        ? 100000
        : (tipo == 2)
        ? 165500
        : 250000;

    double aporteHijos = (hijos > 5 ? 5 : hijos) * (0.10 * sueldo);
    double asistencia = dias > 0.95 * 30 ? sueldo * 0.05 : 0;

    double caja = sueldo * 0.10;
    double seguro = sueldo * 0.02;

    double neto = sueldo + aporteHijos + asistencia - caja - seguro;

    print("Nombre: $nombre");
    print("Cédula: $ci");
    print("Sueldo básico: $sueldo");
    print("Caja ahorro: $caja");
    print("Seguro social: $seguro");
    print("Sueldo neto: $neto\n");
  }
}
