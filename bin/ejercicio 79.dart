import 'dart:io';

void main() {
  stdout.write("Cantidad de autores: ");
  int autores = int.parse(stdin.readLineSync()!);

  int totalLibros = 0;
  int cantCienciaFiccion = 0;
  int cantRomance = 0;

  String autorMasLibros = "";
  int maxLibrosAutor = -1;

  for (int i = 1; i <= autores; i++) {
    stdout.write("\nApellido del autor $i: ");
    String apellido = stdin.readLineSync()!;

    stdout.write("Cantidad de libros escritos por $apellido: ");
    int librosAutor = int.parse(stdin.readLineSync()!);

    totalLibros += librosAutor;

    if (librosAutor > maxLibrosAutor) {
      maxLibrosAutor = librosAutor;
      autorMasLibros = apellido;
    }

    int maxPaginas = -1;
    int codigoMayorPaginas = 0;

    for (int j = 1; j <= librosAutor; j++) {
      stdout.write("\nCódigo del libro $j: ");
      int codigo = int.parse(stdin.readLineSync()!);

      stdout.write("Género del libro $j: ");
      String genero = stdin.readLineSync()!.toLowerCase();

      stdout.write("Número de páginas del libro $j: ");
      int paginas = int.parse(stdin.readLineSync()!);

      // Contadores generales
      if (genero == "ciencia ficcion" || genero == "ciencia ficción") {
        cantCienciaFiccion++;
      }
      if (genero == "romance") {
        cantRomance++;
      }

      // Libro con más páginas por autor
      if (paginas > maxPaginas) {
        maxPaginas = paginas;
        codigoMayorPaginas = codigo;
      }
    }

    // Mostrar datos del autor
    print("\n----- AUTOR: $apellido -----");
    print("Código del libro con mayor número de páginas: $codigoMayorPaginas");
    print("Cantidad de páginas: $maxPaginas\n");
  }

  // Porcentaje de libros de ciencia ficción
  double porcentajeCienciaFiccion = (totalLibros == 0)
      ? 0
      : (cantCienciaFiccion * 100 / totalLibros);

  print("========== RESUMEN GENERAL ==========\n");
  print(
    "Porcentaje de libros de ciencia ficción: "
    "${porcentajeCienciaFiccion.toStringAsFixed(2)}%",
  );
  print("Cantidad de libros de ciencia ficción: $cantCienciaFiccion");
  print("Cantidad de libros de romance: $cantRomance");
  print("Autor con más libros: $autorMasLibros ($maxLibrosAutor libros)");
}
