import 'dart:io';

void main() {
  int abc = 0, ab = 0, ac = 0, bc = 0;
  int a = 0, b = 0, c = 0, ninguno = 0;

  for (int i = 1; i <= 100; i++) {
    stdout.write("Correcta pregunta 1 (0/1): ");
    int p1 = int.parse(stdin.readLineSync()!);

    stdout.write("Correcta pregunta 2 (0/1): ");
    int p2 = int.parse(stdin.readLineSync()!);

    stdout.write("Correcta pregunta 3 (0/1): ");
    int p3 = int.parse(stdin.readLineSync()!);

    if (p1 == 1 && p2 == 1 && p3 == 1) {
      abc++;
    } else if (p1 == 1 && p2 == 1)
      ab++;
    else if (p1 == 1 && p3 == 1)
      ac++;
    else if (p2 == 1 && p3 == 1)
      bc++;

    if (p1 == 1) a++;
    if (p2 == 1) b++;
    if (p3 == 1) c++;

    if (p1 == 0 && p2 == 0 && p3 == 0) ninguno++;
  }

  print("Tres correctas: $abc");
  print("Primera y segunda: $ab");
  print("Primera y tercera: $ac");
  print("Segunda y tercera: $bc");
  print("Primera al menos: $a");
  print("Segunda al menos: $b");
  print("Tercera al menos: $c");
  print("Ninguna correcta: $ninguno");
}
