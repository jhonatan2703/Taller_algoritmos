void main() {
  print("F\tC\tK\tR");
  for (int f = 28; f <= 54; f++) {
    double c = 5 * (f - 32) / 9;
    double r = f + 459.67;
    double k = c + 273.15;
    print(
      "$f\t${c.toStringAsFixed(2)}\t${k.toStringAsFixed(2)}\t${r.toStringAsFixed(2)}",
    );
  }
}
