void main() {
  double suma = 0;
  int k = 1;

  while (true) {
    double valor = (k * k + 1) / k;
    if (suma + valor > 1000) break;
    suma += valor;
    k++;
  }

  print("Términos usados: ${k - 1}");
  print("Suma: $suma");
}
