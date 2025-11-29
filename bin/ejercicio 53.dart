import 'dart:io';

void main() {
  stdout.write("Número de empleados: ");
  int m = int.parse(stdin.readLineSync()!);

  int totalV1 = 0, totalV2 = 0, totalV3 = 0;
  int extranjerosImpar = 0;
  int totalEdad = 0;
  double totalSueldos = 0;

  for (int i = 0; i < m; i++) {
    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Nacionalidad (V/E): ");
    String nac = stdin.readLineSync()!.toUpperCase();

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Tipo empleado (1,2,3): ");
    int tipo = int.parse(stdin.readLineSync()!);

    stdout.write("Horas trabajadas: ");
    int horas = int.parse(stdin.readLineSync()!);

    int pagoHora = (tipo == 1)
        ? 5000
        : (tipo == 2)
        ? 10000
        : 15000;

    int sueldoBasico = horas * pagoHora;

    double ss = sueldoBasico > 100000 ? sueldoBasico * 0.03 : 0;

    if (nac == "V") {
      if (tipo == 1) {
        totalV1++;
      } else if (tipo == 2)
        totalV2++;
      else
        totalV3++;
    } else {
      if (edad % 2 != 0) extranjerosImpar++;
    }

    totalEdad += edad;
    totalSueldos += sueldoBasico;

    print("Sueldo básico: $sueldoBasico - Seguro social: $ss \n$nombre");
  }

  print("Venezolanos tipo 1: $totalV1");
  print("Venezolanos tipo 2: $totalV2");
  print("Venezolanos tipo 3: $totalV3");
  print("Extranjeros con edad impar: $extranjerosImpar");
  print("Promedio edad: ${totalEdad / m}");
  print("Total sueldos: $totalSueldos");
}
