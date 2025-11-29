import 'dart:io';

void main() {
  stdout.write("Ingrese la temperatura en °F: ");
  double t = double.parse(stdin.readLineSync()!);

  String deporte;

  if (t < 10) {
    deporte = "No se recomienda deporte";
  } else if (t <= 32)
    deporte = "Patinaje";
  else if (t <= 70)
    deporte = "Golf";
  else if (t <= 85)
    deporte = "Tenis";
  else
    deporte = "Natación";

  print("Deporte recomendado: $deporte");
}
