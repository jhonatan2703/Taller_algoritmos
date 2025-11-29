import 'dart:io';

void main() {
  stdout.write("Ingrese día: ");
  int d = int.parse(stdin.readLineSync()!);

  stdout.write("Ingrese mes: ");
  int m = int.parse(stdin.readLineSync()!);

  stdout.write("Ingrese año de nacimiento: ");
  int nacimiento = int.parse(stdin.readLineSync()!);

  int YEARActual = DateTime.now().year;
  int edad = YEARActual - nacimiento;

  String signo = "";

  if ((d >= 21 && m == 3) || (d <= 20 && m == 4)) {
    signo = "Aries";
  } else if ((d >= 21 && m == 4) || (d <= 21 && m == 5))
    signo = "Tauro";
  else if ((d >= 22 && m == 5) || (d <= 21 && m == 6))
    signo = "Géminis";
  else if ((d >= 22 && m == 6) || (d <= 23 && m == 7))
    signo = "Cáncer";
  else if ((d >= 24 && m == 7) || (d <= 23 && m == 8))
    signo = "Leo";
  else if ((d >= 24 && m == 8) || (d <= 23 && m == 9))
    signo = "Virgo";
  else if ((d >= 24 && m == 9) || (d <= 23 && m == 10))
    signo = "Libra";
  else if ((d >= 24 && m == 10) || (d <= 22 && m == 11))
    signo = "Escorpio";
  else if ((d >= 23 && m == 11) || (d <= 21 && m == 12))
    signo = "Sagitario";
  else if ((d >= 22 && m == 12) || (d <= 20 && m == 1))
    signo = "Capricornio";
  else if ((d >= 21 && m == 1) || (d <= 19 && m == 2))
    signo = "Acuario";
  else if ((d >= 20 && m == 2) || (d <= 20 && m == 3))
    signo = "Piscis";

  print("\nSigno: $signo");
  print("Edad: $edad años");
}
