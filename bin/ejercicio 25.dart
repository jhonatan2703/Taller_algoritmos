import 'dart:io';

void main() {
  print('CALCULADORA DE AUMENTO SALARIAL\n');

  print("Ingresa el sueldo actual del trabajador (Bs.):");
  double sueldoActual = double.parse(stdin.readLineSync()!);

  double porcentajeAumento;
  double montoAumento;
  double nuevoSueldo;

  if (sueldoActual < 40000) {
    // Aumento del 15% para sueldos menores a Bs. 40000
    porcentajeAumento = 15;
    montoAumento = sueldoActual * 0.15;
    nuevoSueldo = sueldoActual + montoAumento;
  } else {
    // Aumento del 12% para sueldos de Bs. 40000 o más
    porcentajeAumento = 12;
    montoAumento = sueldoActual * 0.12;
    nuevoSueldo = sueldoActual + montoAumento;
  }

  print('\nRESULTADO:');
  print('Sueldo actual: Bs. ${sueldoActual.toStringAsFixed(2)}');
  print('Aumento aplicado: ${porcentajeAumento.toStringAsFixed(0)}%');
  print('Monto del aumento: Bs. ${montoAumento.toStringAsFixed(2)}');
  print('NUEVO SUELDO: Bs. ${nuevoSueldo.toStringAsFixed(2)}');
}
