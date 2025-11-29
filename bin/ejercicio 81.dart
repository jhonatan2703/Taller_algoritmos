import 'dart:io';

void main() {
  stdout.write("Cantidad de estados: ");
  int estCount = int.parse(stdin.readLineSync()!);

  // Información por estado
  Map<String, String> estNombre = {};
  Map<String, double> estNetoTotal = {};
  Map<String, int> estCiudades = {};
  Map<String, int> estNoCumplen = {};
  Map<String, int> estCumplen40y60 = {};

  for (int e = 1; e <= estCount; e++) {
    stdout.write("\nCódigo del estado: ");
    String codEst = stdin.readLineSync()!;

    stdout.write("Nombre del estado: ");
    String nomEst = stdin.readLineSync()!;

    estNombre[codEst] = nomEst;
    estNetoTotal[codEst] = 0;
    estCiudades[codEst] = 0;
    estNoCumplen[codEst] = 0;
    estCumplen40y60[codEst] = 0;

    stdout.write("Cantidad de ciudades en el estado: ");
    int ciudades = int.parse(stdin.readLineSync()!);

    for (int c = 1; c <= ciudades; c++) {
      stdout.write("\nCódigo de la ciudad: ");
      String codCiudad = stdin.readLineSync()!;

      stdout.write("Nombre de la ciudad: ");
      String nomCiudad = stdin.readLineSync()!;

      stdout.write("Cantidad de unidades esperadas: ");
      int meta = int.parse(stdin.readLineSync()!);

      estCiudades[codEst] = estCiudades[codEst]! + 1;

      double totalNetoCiudad = 0;
      double totalBrutoCiudad = 0;
      double comisionTienda = 0;
      double comisionCalle = 0;

      int totalUnidades = 0;

      stdout.write("Cantidad de canales de comercialización: ");
      int canales = int.parse(stdin.readLineSync()!);

      double mayorNetoCanal = -1;
      int canalMayor = 0;

      int vendedorMenorUnidades = 0;
      int menorUnidades = 999999999;

      for (int k = 1; k <= canales; k++) {
        stdout.write("\nCódigo del canal: ");
        int codCanal = int.parse(stdin.readLineSync()!);

        stdout.write("Cantidad de vendedores del canal: ");
        int vendedores = int.parse(stdin.readLineSync()!);

        double netoCanal = 0;

        for (int v = 1; v <= vendedores; v++) {
          stdout.write("\nCódigo del vendedor: ");
          int codV = int.parse(stdin.readLineSync()!);

          stdout.write("Unidades vendidas por este vendedor: ");
          int unidades = int.parse(stdin.readLineSync()!);

          stdout.write("Monto total bruto vendido por este vendedor: ");
          double bruto = double.parse(stdin.readLineSync()!);

          totalUnidades += unidades;
          totalBrutoCiudad += bruto;

          // Clasificar vendedor
          String tipo = codV.toString().substring(0, 2);
          double comision = 0;

          if (tipo == "11") {
            comision = bruto * 0.10;
            comisionTienda += comision;
          } else if (tipo == "12") {
            comision = bruto * 0.15;
            comisionCalle += comision;
          }

          double neto = bruto - comision;
          netoCanal += neto;

          // Vendedor con menor unidades
          if (unidades < menorUnidades) {
            menorUnidades = unidades;
            vendedorMenorUnidades = codV;
          }
        }

        // Canal con mayor neto
        if (netoCanal > mayorNetoCanal) {
          mayorNetoCanal = netoCanal;
          canalMayor = codCanal;
        }

        totalNetoCiudad += mayorNetoCanal;
      }

      // Mostrar resultados de la ciudad
      print("\n========= RESULTADO DE LA CIUDAD =========");
      print("Código: $codCiudad");
      print("Nombre: $nomCiudad");
      print("Total de unidades vendidas: $totalUnidades");
      print("Monto total bruto: $totalBrutoCiudad");
      print("Comisión vendedores de tienda: $comisionTienda");
      print("Comisión vendedores de calle: $comisionCalle");
      print("Canal con mayor monto neto: $canalMayor");
      print("Vendedor con menor unidades vendidas: $vendedorMenorUnidades");

      // Evaluación contra meta
      if (totalUnidades < meta) {
        estNoCumplen[codEst] = estNoCumplen[codEst]! + 1;
      }

      if (totalUnidades >= meta * 1.40 && totalUnidades <= meta * 1.60) {
        estCumplen40y60[codEst] = estCumplen40y60[codEst]! + 1;
      }

      estNetoTotal[codEst] = estNetoTotal[codEst]! + totalNetoCiudad;
    }
  }

  // ========== RESULTADO POR ESTADO ==========
  print("\n================= RESULTADO POR ESTADO =================\n");

  estNetoTotal.forEach((codEst, neto) {
    String nom = estNombre[codEst]!;

    int totalC = estCiudades[codEst]!;
    int noCumplen = estNoCumplen[codEst]!;
    int cumplen40_60 = estCumplen40y60[codEst]!;

    double porcNoCumplen = (noCumplen * 100) / totalC;

    print("\nEstado $codEst — $nom");
    print("Monto neto vendido: $neto");
    print(
      "Porcentaje de ciudades que NO alcanzaron lo esperado: "
      "${porcNoCumplen.toStringAsFixed(2)}%",
    );
    print("Ciudades entre 40% y 60% sobre la meta: $cumplen40_60");
  });
}
