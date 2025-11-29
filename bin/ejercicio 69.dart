int sumaDiv(int n) {
  int s = 0;
  for (int i = 1; i < n; i++) {
    if (n % i == 0) s += i;
  }
  return s;
}

void main() {
  int pares = 0;
  int n = 1;

  while (pares < 3) {
    int s = sumaDiv(n);
    if (s > n && sumaDiv(s) == n) {
      print("$n y $s");
      pares++;
    }
    n++;
  }
}
