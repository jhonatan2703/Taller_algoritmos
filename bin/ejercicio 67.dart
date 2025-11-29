void main() {
  int deuda = 12775;
  int pago = 100;
  int incremento = 125;

  int contador = 0;
  int pendiente = deuda;

  while (pendiente > 0) {
    print("Pago: $pago - Pendiente antes del pago: $pendiente");
    pendiente -= pago;
    pago += incremento;
    contador++;
  }

  print("Número de pagos: $contador");
  print("Último pago: ${pago - incremento}");
}
