import 'dart:io';

void main() {
  stdout.write("Superficie en hectáreas: ");
  double hect = double.parse(stdin.readLineSync()!);
  double metros = hect * 10000;

  double pinoPct, oyamelPct, cedroPct;

  if (metros > 1000000) {
    pinoPct = 0.70;
    oyamelPct = 0.20;
    cedroPct = 0.10;
  } else {
    pinoPct = 0.50;
    oyamelPct = 0.30;
    cedroPct = 0.20;
  }

  double pinoSup = metros * pinoPct;
  double oyamelSup = metros * oyamelPct;
  double cedroSup = metros * cedroPct;

  int pinos = ((pinoSup / 10) * 8).toInt();
  int oyameles = ((oyamelSup / 15) * 15).toInt();
  int cedros = ((cedroSup / 18) * 10).toInt();

  print("Pinos: $pinos");
  print("Oyameles: $oyameles");
  print("Cedros: $cedros");
}
