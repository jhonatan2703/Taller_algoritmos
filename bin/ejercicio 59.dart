import 'dart:io';

void main() {
  double menorProg = 999;
  int sinIngles = 0, conIngles = 0;
  int aprobTodos = 0;
  double sumaProg = 0;
  int countProg = 0;
  int reproMat = 0, totalMat = 0;

  while (true) {
    stdout.write("Nombre (FIN para terminar): ");
    String nombre = stdin.readLineSync()!;
    if (nombre.toUpperCase() == "FIN") break;

    stdout.write("Matemática: ");
    double mat = double.parse(stdin.readLineSync()!);

    stdout.write("Programación: ");
    double prog = double.parse(stdin.readLineSync()!);

    stdout.write("Inglés (-1 si no presentó): ");
    double ing = double.parse(stdin.readLineSync()!);

    if (prog < menorProg) menorProg = prog;

    if (ing == -1) {
      sinIngles++;
    } else {
      conIngles++;
    }

    if (mat >= 10 && prog >= 10 && ing >= 10) aprobTodos++;

    sumaProg += prog;
    countProg++;

    if (mat < 10) reproMat++;
    totalMat++;
  }

  print("Nota menor de programación: $menorProg");
  print(
    "Porcentaje sin inglés: ${conIngles == 0 ? 0 : (sinIngles / conIngles) * 100}%",
  );
  print("Aprobaron todo: $aprobTodos");
  print("Promedio programación: ${sumaProg / countProg}");
  print("Porcentaje reprob Mat: ${(reproMat / totalMat) * 100}%");
}
