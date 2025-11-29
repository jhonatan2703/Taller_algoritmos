import 'dart:io';

void main() {
  stdout.write("Cantidad de grupos: ");
  int g = int.parse(stdin.readLineSync()!);

  double sumaGeneral = 0; // Suma de todos los promedios de todos los grupos

  for (int i = 1; i <= g; i++) {
    stdout.write("\nCantidad de alumnos del grupo $i: ");
    int n = int.parse(stdin.readLineSync()!);

    double sumaGrupo =
        0; // Suma de los promedios de todos los alumnos del grupo

    for (int j = 1; j <= n; j++) {
      stdout.write("\nCantidad de materias del alumno $j: ");
      int m = int.parse(stdin.readLineSync()!);

      double sumaAlumno = 0;

      for (int k = 1; k <= m; k++) {
        stdout.write("Nota 1 de la materia $k: ");
        double n1 = double.parse(stdin.readLineSync()!);

        stdout.write("Nota 2 de la materia $k: ");
        double n2 = double.parse(stdin.readLineSync()!);

        stdout.write("Nota 3 de la materia $k: ");
        double n3 = double.parse(stdin.readLineSync()!);

        double promedioMateria = (n1 + n2 + n3) / 3;
        sumaAlumno += promedioMateria;
      }

      double promedioAlumno = sumaAlumno / m;
      sumaGrupo += promedioAlumno;

      print("Promedio del alumno $j: $promedioAlumno");
    }

    double promedioGrupo = sumaGrupo / n;
    sumaGeneral += promedioGrupo;

    print("\nPromedio del grupo $i: $promedioGrupo\n");
  }

  double promedioGeneral = sumaGeneral / g;
  print("PROMEDIO GENERAL DE TODOS LOS GRUPOS: $promedioGeneral");
}
