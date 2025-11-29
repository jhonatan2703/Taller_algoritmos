import 'dart:io';

void main() {
  // PVP de los productos (1 al 3)
  const precios = {1: 10.0, 2: 20.0, 3: 30.0};

  stdout.write("Cantidad de sucursales: ");
  int cantSucursales = int.parse(stdin.readLineSync()!);

  int sucursalesCumplen = 0;

  for (int s = 1; s <= cantSucursales; s++) {
    stdout.write("\nCódigo de la sucursal: ");
    int codSuc = int.parse(stdin.readLineSync()!);

    stdout.write("Descripción de la sucursal: ");
    String descripcion = stdin.readLineSync()!;

    stdout.write("Monto de venta esperado: ");
    double montoEsperado = double.parse(stdin.readLineSync()!);

    stdout.write("Cantidad de puntos de venta de la sucursal: ");
    int puntos = int.parse(stdin.readLineSync()!);

    double totalSucursal = 0;

    int puntoMayorComision = 0;
    double mayorComision = -1;

    // Procesar puntos de venta
    for (int p = 1; p <= puntos; p++) {
      stdout.write("\nCódigo del punto de venta: ");
      int codPV = int.parse(stdin.readLineSync()!);

      int u1, u2, u3;

      stdout.write("Unidades vendidas del producto 1: ");
      u1 = int.parse(stdin.readLineSync()!);

      stdout.write("Unidades vendidas del producto 2: ");
      u2 = int.parse(stdin.readLineSync()!);

      stdout.write("Unidades vendidas del producto 3: ");
      u3 = int.parse(stdin.readLineSync()!);

      // Venta bruta
      double ventaBruta =
          u1 * precios[1]! + u2 * precios[2]! + u3 * precios[3]!;

      double comision = ventaBruta * 0.10;
      double neto = ventaBruta - comision;

      // Producto con menor venta
      int menorProd = 1;
      int menorCant = u1;

      if (u2 < menorCant) {
        menorProd = 2;
        menorCant = u2;
      }
      if (u3 < menorCant) {
        menorProd = 3;
        menorCant = u3;
      }

      print("\n--- PUNTO DE VENTA $codPV ---");
      print("Unidades vendidas: P1=$u1  P2=$u2  P3=$u3");
      print("Monto neto de venta: $neto");
      print("Comisión pagada a vendedores: $comision");
      print("Producto con menor venta: $menorProd");

      totalSucursal += neto;

      // Mayor comisión en el punto de venta
      if (comision > mayorComision) {
        mayorComision = comision;
        puntoMayorComision = codPV;
      }
    }

    // Porcentaje de venta vs esperado
    double porcentajeSucursal = (totalSucursal * 100) / montoEsperado;

    if (totalSucursal >= montoEsperado) sucursalesCumplen++;

    print("\n====== RESUMEN SUCURSAL $codSuc ======");
    print("Descripción: $descripcion");
    print("Monto total vendido: $totalSucursal");
    print("Porcentaje alcanzado: ${porcentajeSucursal.toStringAsFixed(2)}%");
    print(
      "Punto con mayor comisión: $puntoMayorComision  (Monto: $mayorComision)",
    );
  }

  // Porcentaje de sucursales que cumplieron meta
  double porcentajeCumplen = (sucursalesCumplen * 100) / cantSucursales;

  print("\n===== RESULTADO GENERAL =====");
  print(
    "Porcentaje de sucursales que alcanzaron lo esperado: "
    "${porcentajeCumplen.toStringAsFixed(2)}%",
  );
}
