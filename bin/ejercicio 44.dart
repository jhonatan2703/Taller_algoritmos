import 'dart:io';

void main() {
  stdout.write("Monto de la hipoteca: ");
  double hipoteca = double.parse(stdin.readLineSync()!);

  stdout.write("Inversión total necesaria: ");
  double total = double.parse(stdin.readLineSync()!);

  double inversionPersona = 0, inversionSocio = 0;

  if (hipoteca < 1000000) {
    inversionPersona = total * 0.5;
    inversionSocio = total * 0.5;
  } else {
    inversionPersona = hipoteca;
    double restante = total - hipoteca;
    inversionSocio = restante / 2;
    inversionPersona += restante / 2;
  }

  print("Persona invierte: $inversionPersona");
  print("Socio invierte: $inversionSocio");
}
