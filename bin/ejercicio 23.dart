import 'dart:io';

void main() {
  print('CALCULADORA DE INGRESOS - PLANTA PRODUCTORA DE MAÍZ\n');

  // Constantes de embalaje
  const int kgPorBulto = 24; // paquetes de 1 kg por bulto
  const int litrosPorCaja = 15; // envases por caja

  print("Ingresa los kilogramos de harina obtenidos (M):");
  int kgHarina = int.parse(stdin.readLineSync()!);

  print("Ingresa los litros de aceite obtenidos (N):");
  int litrosAceite = int.parse(stdin.readLineSync()!);

  print("Ingresa el precio de venta de un bulto de harina (B1):");
  double precioBulto = double.parse(stdin.readLineSync()!);

  print("Ingresa el precio de venta de una caja de aceite (B2):");
  double precioCaja = double.parse(stdin.readLineSync()!);

  print("Ingresa el precio al detal por kg de harina (B3):");
  double precioDetalHarina = double.parse(stdin.readLineSync()!);

  print("Ingresa el precio al detal por litro de aceite (B4):");
  double precioDetalAceite = double.parse(stdin.readLineSync()!);

  // Calcular bultos de harina y kg sobrantes
  int bultosHarina = kgHarina ~/ kgPorBulto;
  int kgHarinaSobrante = kgHarina % kgPorBulto;

  // Calcular cajas de aceite y litros sobrantes
  int cajasAceite = litrosAceite ~/ litrosPorCaja;
  int litrosAceiteSobrante = litrosAceite % litrosPorCaja;

  // Calcular ingresos por harina
  double ingresosBultos = bultosHarina * precioBulto;
  double ingresosHarinaDetal = kgHarinaSobrante * precioDetalHarina;
  double ingresosHarinaTotal = ingresosBultos + ingresosHarinaDetal;

  // Calcular ingresos por aceite
  double ingresosCajas = cajasAceite * precioCaja;
  double ingresosAceiteDetal = litrosAceiteSobrante * precioDetalAceite;
  double ingresosAceiteTotal = ingresosCajas + ingresosAceiteDetal;

  // Calcular ingreso total
  double ingresoTotal = ingresosHarinaTotal + ingresosAceiteTotal;

  // Mostrar resultados
  print('\nPRODUCCIÓN POR TONELADA DE MAÍZ:');
  print('Harina producida: $kgHarina kg');
  print('Aceite producido: $litrosAceite litros');

  print('\nVENTA DE HARINA:');
  print(
    'Bultos completos: $bultosHarina × Bs. ${precioBulto.toStringAsFixed(2)} = Bs. ${ingresosBultos.toStringAsFixed(2)}',
  );
  print(
    'Kg al detal: $kgHarinaSobrante × Bs. ${precioDetalHarina.toStringAsFixed(2)} = Bs. ${ingresosHarinaDetal.toStringAsFixed(2)}',
  );
  print('Subtotal harina: Bs. ${ingresosHarinaTotal.toStringAsFixed(2)}');

  print('\nVENTA DE ACEITE:');
  print(
    'Cajas completas: $cajasAceite × Bs. ${precioCaja.toStringAsFixed(2)} = Bs. ${ingresosCajas.toStringAsFixed(2)}',
  );
  print(
    'Litros al detal: $litrosAceiteSobrante × Bs. ${precioDetalAceite.toStringAsFixed(2)} = Bs. ${ingresosAceiteDetal.toStringAsFixed(2)}',
  );
  print('Subtotal aceite: Bs. ${ingresosAceiteTotal.toStringAsFixed(2)}');

  print('\nINGRESO TOTAL: Bs. ${ingresoTotal.toStringAsFixed(2)}');
}
